From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets-filetote: 1.3.5 -> 1.3.6, migrate to uv-build
Date: Sun, 03 May 2026 16:51:40 +0000
Message-ID: <481370.rc3178436884@nixpkgs.nixlore.dev>
In-Reply-To: <481370.patch.d1512b7942f8@nixpkgs.nixlore.dev>
References: <481370@nixpkgs.nixlore.dev> <481370.patch.d1512b7942f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481370#discussion_r3178436884
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix

Looks like something changed in nixpkgs' Python packaging, currently the build fails with:
```plain
error: buildPythonPackage: Deprecated flag pytestFlagsArray found at /nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-source/overlay/beets-filetote.nix:96
Use pytestFlags or (enabled|disabled)(TestPaths|Tests|TestMarks) instead.
```

```suggestion
  pytestFlags = [
```

(GH suggestion appears weirdly -- replacing `pytestFlagsArray` with `pytestFlags` fixes the build)
