From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umka-lang: init at 1.5.4
Date: Mon, 03 Nov 2025 15:33:22 +0000
Message-ID: <457910.rc2486915319@nixpkgs.nixlore.dev>
In-Reply-To: <457910.rc2485401789@nixpkgs.nixlore.dev>
References: <457910@nixpkgs.nixlore.dev> <457910.rc2485401789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457910#discussion_r2486915319
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umka/package.nix b/pkgs/by-name/um/umka/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "vtereshkov";
> +    repo = "umka-lang";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-UerEmJdD0/Hx/Pqw3NI3cZwjkX9lRWqI5rL0GGYKFwc=";
> +  };
> +
> +  outputs = [

But according to https://clang.llvm.org/docs/ClangCommandLineReference.html#cmdoption-clang-malign-double:

> -malign-double
> 
> Align doubles to two words in structs **(x86 only)**

Would be better to ask upstream how this option affects and maybe we can skip it for non-x86 arch or restrict platforms to x86 only.
