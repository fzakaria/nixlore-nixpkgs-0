From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-cpp-stl-runtime: init at 0.11
Date: Wed, 22 Oct 2025 13:04:50 +0000
Message-ID: <454243.rc2452030639@nixpkgs.nixlore.dev>
In-Reply-To: <454243.patch.3488184ee710@nixpkgs.nixlore.dev>
References: <454243@nixpkgs.nixlore.dev> <454243.patch.3488184ee710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454243#discussion_r2452030639
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaitai-struct-cpp-stl-runtime/package.nix b/pkgs/by-name/ka/kaitai-struct-cpp-stl-runtime/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "kaitai_struct_cpp_stl_runtime";
> +    rev = "${finalAttrs.version}";
> +    sha256 = "sha256-2glGPf08bkzvnkLpQIaG2qiy/yO+bZ14hjIaCKou2vU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    gtest

I noticed that there are unit tests using gtest in the repository, but adding gtest to the inputs will not enable them automatically. Please add:

```nix
nativeBuildInputs = [ ctestCheckHook ];
doCheck = true;
```
