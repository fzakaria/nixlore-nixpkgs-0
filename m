From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Sun, 05 Jul 2026 10:18:08 +0000
Message-ID: <537184.rc3524683476@nixpkgs.nixlore.dev>
In-Reply-To: <537184.rc3520831686@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.rc3520831686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3524683476
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    displayName = builtins.replaceStrings [ "c++" ] [ "C++ " ] std;
> +    argv = [
> +      "${xeus-cpp}/bin/xcpp"
> +      "-std=${std}"
> +      "-f"
> +      "{connection_file}"
> +    ];
> +    language = "cpp";

I would say `"metadata": {"debugger": false }` is not useful because that's the default. 

I looked it up and it says `kernel_protocol_version` is optional. It may be useful, especially to indicate that the kernel supports the handshake procedure introduced in version 5.6. But we don't include it in other kernels in Nixpkgs, so I could go either way here.
