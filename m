From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcamera: 0.7.0 -> 0.7.2
Date: Fri, 14 Aug 2026 08:28:03 +0000
Message-ID: <530557.rc3782226553@nixpkgs.nixlore.dev>
In-Reply-To: <530557.patch.038675afe21c@nixpkgs.nixlore.dev>
References: <530557@nixpkgs.nixlore.dev> <530557.patch.038675afe21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530557#discussion_r3782226553
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix

Why not like this? More readable than the duplicated `lib.mesonEnable` lines.
```
    lib.mapAttrsToList lib.mesonEnable {
      v4l2 = true;
      tracing = withTracing;
      qcam = withQcam;
      # ...
    }
```
