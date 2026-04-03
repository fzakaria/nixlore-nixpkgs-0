From: "luishfonseca" <luishfonseca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/collabora-online: Can't add WOPI proof key pair
Date: Fri, 03 Apr 2026 12:54:41 +0000
Message-ID: <459596.c4183364646@nixpkgs.nixlore.dev>
In-Reply-To: <459596@nixpkgs.nixlore.dev>
References: <459596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459596#issuecomment-4183364646
X-GitHub-Login: luishfonseca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this admittedly hacky workaround, it seems to be working.

Before starting coolwsd a service runs that links the ephemeral `/run/coolwsd-config` to the store path. Then it generates a proof_key in `/var/lib/cool/proof_key`. Finally, it links the key to `/run/coolwsd-config/proof_key`.

This ephemeral config directory is bind mounted read only on top of the store path.

```nix
systemd.services = {
  collabora-proofkey = {
    before = ["coolwsd.service"];
    requiredBy = ["coolwsd.service"];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      StateDirectory = "cool";
      RuntimeDirectory = "coolwsd-config";
      User = "cool";
      Group = "cool";
    };
    script = ''
      ln -s ${config.services.collabora-online.package}/etc/coolwsd/* "$RUNTIME_DIRECTORY/"
      if [ ! -f "$STATE_DIRECTORY/proof_key" ]; then
        ${pkgs.openssh}/bin/ssh-keygen -t rsa -N "" -m PEM -f "$STATE_DIRECTORY/proof_key"
      fi
      ln -sf "$STATE_DIRECTORY/proof_key" "$RUNTIME_DIRECTORY/proof_key"
      ln -sf "$STATE_DIRECTORY/proof_key.pub" "$RUNTIME_DIRECTORY/proof_key.pub"
    '';
  };

  coolwsd.serviceConfig.BindReadOnlyPaths = [
    "/run/coolwsd-config:${config.services.collabora-online.package}/etc/coolwsd"
  ];
};
```
