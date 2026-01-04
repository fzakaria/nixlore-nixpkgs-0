From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Sun, 04 Jan 2026 03:17:40 +0000
Message-ID: <464322.c3707577332@nixpkgs.nixlore.dev>
In-Reply-To: <464322@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#issuecomment-3707577332
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jeltsch There are a few options:

1. You can wait for this PR to merge. Since it is backward-compatible, we can probably also backport it to 25.11.

2. There are various ways to apply a patch to the nixpkgs version that you use to build your system. You could maintain a local nixpkgs fork, or patch nixpkgs programmatically and use it with IFD.

3. You can use the `rules` option. Caveat: This option is experimental and very likely to see breaking changes in the future. (See https://github.com/NixOS/nixpkgs/pull/255547 for details.) But for a temporary patch until this PR merges, it's a good option. You would configure it like this (untested):
    
    ```nix
    {
      security.pam.services =
        let
          serviceConfig = {
            rules.session.umask = {
              control = "optional";
              modulePath = "${config.security.pam.package}/lib/security/pam_umask.so";
            };
          };
        in
          {
            # PAM services to add the umask rule to:
            login = serviceConfig;
            systemd-user = serviceConfig;
          };
    }
    ```
    
    One shortcoming of this option is that you cannot add the rule to every PAM service at once. You have to choose the specific services to get the rule.
