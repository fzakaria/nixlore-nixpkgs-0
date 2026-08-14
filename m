From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcamera: 0.7.0 -> 0.7.2
Date: Fri, 14 Aug 2026 08:35:17 +0000
Message-ID: <530557.rc3782266503@nixpkgs.nixlore.dev>
In-Reply-To: <530557.patch.038675afe21c@nixpkgs.nixlore.dev>
References: <530557@nixpkgs.nixlore.dev> <530557.patch.038675afe21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530557#discussion_r3782266503
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix

By using `fetchFromGitLab` like this together with `passtru.updateScript = nix-update-script { };`, we can enable automatic updates. (nix-update can only determine the latest version with the Gitlab repository and not with the bare Git repository) 
```
  src = fetchFromGitLab {
    domain = "gitlab.freedesktop.org";
    owner = "camera";
    repo = "libcamera";
    tag = "v${finalAttrs.version}";
    hash = "sha256-vhFkeT1j2KKm+CVvGrtH5BEYJSEdaX7N7DRdA0a9EWk=";
  };
```
