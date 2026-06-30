From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Tue, 30 Jun 2026 23:00:27 +0000
Message-ID: <537184.rc3502295461@nixpkgs.nixlore.dev>
In-Reply-To: <537184.rc3502081055@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.rc3502081055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3502295461
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix
> @@ -0,0 +1,184 @@
> [...]
> +
> +  passthru = {
> +    inherit backend;
> +    flags = interpreterArgs;
> +  };
> +
> +  meta = {
> +    description = "Jupyter kernel for C++ based on clang-repl/Cling via CppInterOp (${backend} backend)";

Yeah, I found one shortcoming of Cling already where you can't put an #include line in the same code block as normal code.

We have the default set to `clang-repl` so users would have to deliberately override to get Cling.

I just shortened this description text.
