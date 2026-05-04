From: "AkosSeres" <AkosSeres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: build from source and 0.14.2 -> 0.14.3
Date: Mon, 04 May 2026 18:29:44 +0000
Message-ID: <515962.rc3183634509@nixpkgs.nixlore.dev>
In-Reply-To: <515962.rc3178502114@nixpkgs.nixlore.dev>
References: <515962@nixpkgs.nixlore.dev> <515962.rc3178502114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515962#discussion_r3183634509
X-GitHub-Login: AkosSeres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-cli/libsignal-jni.nix b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  RUSTFLAGS = "--cfg aes_armv8 --cfg tokio_unstable";
> +
> +  env = {
> +    BORING_BSSL_SOURCE_EXTERNAL = "0";
> +  };
> +
> +  doCheck = false;

Removed this line, there are no tests in libsignal, but if added in future, then it's better to enable tests
