From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-llvm: 7.1.1 -> 7.2.0
Date: Sun, 25 Oct 2026 20:41:38 +0000
Message-ID: <578539.rc4372324420@nixpkgs.nixlore.dev>
In-Reply-To: <578539.patch.4029bcf93343@nixpkgs.nixlore.dev>
References: <578539@nixpkgs.nixlore.dev> <578539.patch.4029bcf93343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578539#discussion_r4372324420
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -182,6 +174,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    # These unqualified calls also find the other ipc::*::put overloads through
> +    # the friend declarations on ipc::handle, which GCC rejects as ambiguous in
> +    # C++20 mode, breaking any host code that includes <sycl/sycl.hpp>.
> +    substituteInPlace sycl/include/sycl/ext/oneapi/experimental/ipc_event.hpp \
> +      --replace-fail 'return put(IpcHandle, Ctx);' 'return ipc::event::put(IpcHandle, Ctx);'
> +    substituteInPlace sycl/include/sycl/ext/oneapi/experimental/ipc_physical_memory.hpp \
> +      --replace-fail 'return put(ipc_handle, Ctx);' 'return ipc::physical_memory::put(ipc_handle, Ctx);'

This sounds like a bug upstream, is there an issue we could link here?
