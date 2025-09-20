From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration-ng: wait for `NameOwnerChanged` after systemd `Reexecute`
Date: Sat, 20 Sep 2025 09:34:13 +0000
Message-ID: <442756.rc2365557165@nixpkgs.nixlore.dev>
In-Reply-To: <442756.rc2347494162@nixpkgs.nixlore.dev>
References: <442756@nixpkgs.nixlore.dev> <442756.rc2347494162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442756#discussion_r2365557165
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -931,6 +951,53 @@ fn remove_file_if_exists(p: impl AsRef<Path>) -> std::io::Result<()> {
> [...]
> +            },
> +        )
> +        .context("Failed to add signal match for DBus name owner changes")?;
> +
> +    let bus_name = BusName::from("org.freedesktop.systemd1");
> +    let object_path = dbus::Path::from("/org/freedesktop/systemd1");
> +    let interface = Interface::new("org.freedesktop.systemd1.Manager").unwrap();
> +    let method_name = Member::new("Reexecute").unwrap();

Those functions return an error if the interface/member name does not follow the [rules](https://dbus.freedesktop.org/doc/dbus-specification.html#message-protocol-names) in the specification. But because they are constants here, we know that the names are valid and that no error will be returned.

I've changed to use an `expect()`. Tell me if you want me to change it back.
