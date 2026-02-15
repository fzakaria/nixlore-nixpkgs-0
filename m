From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfait: init at 0.4.9
Date: Sun, 15 Feb 2026 03:19:09 +0000
Message-ID: <490556.rc2808440699@nixpkgs.nixlore.dev>
In-Reply-To: <490556.r3803300767@nixpkgs.nixlore.dev>
References: <490556@nixpkgs.nixlore.dev> <490556.r3803300767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490556#discussion_r2808440699
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pake/package.nix b/pkgs/by-name/pa/pake/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    gtk3
> +    libsoup_2_4
> +    cairo
> +    gdk-pixbuf
> +    glib
> +    openssl
> +    dbus
> +  ];

`webkitgtk_6_0` is the GTK4/WebKitGTK 6 stack and is typically paired with libsoup 3 (not `libsoup_2_4`) and not `gtk3`. This combination is very likely inconsistent and can cause build/link/runtime issues. Align dependencies to the WebKitGTK major version you’re targeting (either switch to the matching WebKitGTK package for GTK3/libsoup2, or update the rest of the stack to GTK4/libsoup3).
