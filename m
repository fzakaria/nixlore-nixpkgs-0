From: "dxshie" <dxshie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pam: security.pam.services.<name>.logFailures option does not work - pam_faillock misconfigured
Date: Mon, 16 Mar 2026 16:16:46 +0000
Message-ID: <486259.c4068898348@nixpkgs.nixlore.dev>
In-Reply-To: <486259@nixpkgs.nixlore.dev>
References: <486259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486259#issuecomment-4068898348
X-GitHub-Login: dxshie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this does indeed not work.
The required folder structure for `faillock` and `faillog` does not exist.
As I was trying to add a feature that shutsdown the system on to many login attempts for hyprlock i figured some workarounds

this is my solution
```nix
{ pkgs, username, ... }:
let
  check-failed-logins = pkgs.writeScriptBin "check-failed-logins" ''
    #!${pkgs.bash}/bin/bash

    failures=$(${pkgs.pam}/bin/faillock --user "$PAM_USER" | ${pkgs.gnugrep}/bin/grep -c "SVC")

    if [ "$failures" -ge 3 ]; then
        ${pkgs.systemd}/bin/systemctl poweroff
    fi

    exit 0
  '';
in
{
  environment.systemPackages = [
    check-failed-logins
  ];
  systemd.tmpfiles.rules = [
    "d /var/log/faillog 0755 ${username} wheel -"
    "d /var/run/faillock 0755 ${username} wheel -"
    "f /var/run/faillock/${username} 0755 ${username} wheel -"
  ];
  security.pam.services.hyprlock.text = ''
    # Faillock checks before actual auth
    auth required pam_faillock.so preauth silent deny=3 fail_interval=600 unlock_time=0
    auth [success=1 default=bad] pam_unix.so try_first_pass
    auth required pam_faillock.so authfail deny=3 fail_interval=600 unlock_time=0

    # Run script only if auth fails after all checks
    auth [default=ignore] pam_exec.so /run/current-system/sw/bin/check-failed-logins

    # Include the usual account/password/session modules
    account include common-account
    password include common-password
    session include common-session
  '';
}
```
