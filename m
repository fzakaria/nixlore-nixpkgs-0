From: "Dinth" <Dinth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/apparmor: causes `audit-rules-nixos.service` to fail
Date: Mon, 09 Feb 2026 11:04:56 +0000
Message-ID: <483085.c3871057167@nixpkgs.nixlore.dev>
In-Reply-To: <483085@nixpkgs.nixlore.dev>
References: <483085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483085#issuecomment-3871057167
X-GitHub-Login: Dinth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK i think i got a workaround:
```
  security.audit.enable = true;
  security.auditd.enable = false;
  systemd.services.audit-rules-nixos.serviceConfig.ExecStart = lib.mkForce [
    ""
    (pkgs.writeShellScript "load-audit-rules" ''

      ${pkgs.audit}/bin/auditctl -D

      ${lib.concatMapStringsSep "\n" (rule:
        "${pkgs.audit}/bin/auditctl ${rule}"
      ) config.security.audit.rules}

      ${pkgs.audit}/bin/auditctl -e 1 || true

      exit 0
    '')
  ];
```
