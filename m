From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Some CMake v4 fixes
Date: Thu, 25 Sep 2025 15:49:21 +0000
Message-ID: <444660.rc2379612580@nixpkgs.nixlore.dev>
In-Reply-To: <444660.patch.895b62aa0e3e@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev> <444660.patch.895b62aa0e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660#discussion_r2379612580
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qdldl/use-qdldl.patch b/pkgs/development/python-modules/qdldl/use-qdldl.patch
> @@ -0,0 +1,93 @@
> [...]
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -97,10 +97,11 @@ class build_ext_qdldl(build_ext):
> + qdldl = Extension('qdldl',
> +                   sources=glob(os.path.join('cpp', '*.cpp')),
> +                   include_dirs=[os.path.join('c'),
> +-                                os.path.join('c', 'qdldl', 'include'),
> ++                                "@qdldl@/include",

```suggestion
-                                os.path.join('c', 'qdldl', 'include'),
+                                os.path.join("@qdldl@", "include"),
```

Nit: You are enforcing `/` as a path seperator, something that might not be the case for all platforms. `os.path.join` does the right thing, so we could just keep that and only adjust the `qldl` path.
