From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biliup{,-unwrapped}: init at 1.3.4, drop biliup-rs and create alias
Date: Mon, 07 Dec 2026 11:40:08 +0000
Message-ID: <580073.rc4824755695@nixpkgs.nixlore.dev>
In-Reply-To: <580073.rc4824729902@nixpkgs.nixlore.dev>
References: <580073@nixpkgs.nixlore.dev> <580073.rc4824729902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580073#discussion_r4824755695
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207114008.JNX2suySN7ARINa5g6P9fh-Tf0fk514F1uCFSj6WDao@z>

> diff --git a/pkgs/by-name/bi/biliup/package.nix b/pkgs/by-name/bi/biliup/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    strictDeps = true;
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    passthru.unwrapped = biliup-unwrapped;
> +
> +    meta = (biliup-unwrapped.meta or { }) // {
> +      mainProgram = "biliup";

Also, I guess setting `mainProgram` here is redundant as it just inherits from `biliup-unwrapped.meta.mainProgram`, no?
