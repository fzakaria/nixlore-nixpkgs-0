From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-llvm: 7.1.1 -> 7.2.0
Date: Mon, 26 Oct 2026 17:04:18 +0000
Message-ID: <578539.rc4380150414@nixpkgs.nixlore.dev>
In-Reply-To: <578539.rc4372324420@nixpkgs.nixlore.dev>
References: <578539@nixpkgs.nixlore.dev> <578539.rc4372324420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578539#discussion_r4380150414
X-GitHub-Login: Skyb0rg007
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

Because this PR depends on #578908, I'll just wait a bit. Maybe by the time that PR is merged, my intel/llvm PR will be accepted so I can just `fetchpatch`.
