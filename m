From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration-ng: wait for `NameOwnerChanged` after systemd `Reexecute`
Date: Sun, 14 Sep 2025 18:29:09 +0000
Message-ID: <442756.rc2347493544@nixpkgs.nixlore.dev>
In-Reply-To: <442756.patch.67b8817f2636@nixpkgs.nixlore.dev>
References: <442756@nixpkgs.nixlore.dev> <442756.patch.67b8817f2636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442756#discussion_r2347493544
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/build.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/build.rs
> @@ -18,6 +18,10 @@ fn main() {
>  
>      let out_path = std::path::PathBuf::from(std::env::var("OUT_DIR").unwrap());
>  
> +    let fdo_dbus_code = code_for_dbus_xml(Path::new("src").join("org.freedesktop.DBus.xml"));

small nit: can we move org.freedesktop.DBus.xml to be adjacent to `build.rs`?
