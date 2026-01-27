From: "hungvvu" <hungvvu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Tue, 27 Jan 2026 12:47:35 +0000
Message-ID: <480355.c3805043368@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3805043368
X-GitHub-Login: hungvvu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke my setup with [nix-sops](https://github.com/Mic92/sops-nix) and I'm not quite sure how to proceed in a non-hacky way that would defeat the point of either the hardening or nix-sops. After doing some troubleshooting, I ended up with the following config:

```nix
  # Add wpa_supplicant to keys group to access sops-managed secrets
  users.users.wpa_supplicant.extraGroups = [ "keys" ];

  # Bind the nix-sops secret paths so wap_supplicant can traverse it
  systemd.services.wpa_supplicant.serviceConfig.BindReadOnlyPaths = [
    "/run/secrets.d" # "/run/secrets"
    "/run/secrets"
  ];

###
### Corporate Wi-Fi setting that uses the certs path
###

# Nix-sops secret mounting
sops.secrets."cert-secret-name" = {
  format = "binary";
  owner = "wpa_supplicant";
  group = "wpa_supplicant";
  mode = "0440";
  sopsFile = ../../cert/path;
  restartUnits = [ "wpa_supplicant.service" ];
  # path = "/etc/wpa_supplicant/cert.pem";
};

###
### Similar config for the other certs
### 
```

(The "path" option doesn't matter, because it only creates a symlink in the destination location to the secret in `/run/secrets/`, so I still have to let wpa_supplicant access that directory either way).

The above config works until a new generation is created, in which case the nix-sops bind mount point changes (for instant, from `/run/secrets.d/12/` to `/run/secrets.d/13/`). The wpa_supplicant service doesn't get restarted because there's no new secret added for the certs that it uses. This means that the `BindReadOnlyPaths` option will still point to the old generation's secret dir after `nixos-rebuild switch`, leading to permission problem.

There's the option to restart `wpa_supplicant` every single build, but I think that seems a bit excessive considering nothing really change about its config. Before the issue I just have the Wi-Fi config read from the secret path `/run/secrets/`, which is symlinked to new generation's secret path by nix-sops.

Any recommendation on this is greatly appreciated.
