From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.12.3 -> 0.12.9
Date: Tue, 23 Sep 2025 12:09:41 +0000
Message-ID: <445185.rc2372099364@nixpkgs.nixlore.dev>
In-Reply-To: <445185.patch.17bc493e8889@nixpkgs.nixlore.dev>
References: <445185@nixpkgs.nixlore.dev> <445185.patch.17bc493e8889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445185#discussion_r2372099364
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix

Also regardin the `nix-update-script`, maybe an `extraArgs` argument should be passed down, so the `webui` also gets updated with the script (could be the cause for now auto-updates being triggered).
Something like this should work:
```nix
  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--subpackage"
      "webui"
    ];
  };
```
If you want, you can put in this commit too, or I can make a separate PR after this gets merged (with 0.12.10 maybe?) since the folder structure changed...
