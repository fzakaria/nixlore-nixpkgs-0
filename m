From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] limine-install-ng: init at 0.1.0
Date: Sat, 28 Nov 2026 08:14:12 +0000
Message-ID: <589509.rc4726153822@nixpkgs.nixlore.dev>
In-Reply-To: <589509.patch.4f6ad96a3f83@nixpkgs.nixlore.dev>
References: <589509@nixpkgs.nixlore.dev> <589509.patch.4f6ad96a3f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589509#discussion_r4726153822
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine-install-ng/src/install/files.rs b/pkgs/by-name/li/limine-install-ng/src/install/files.rs
> @@ -0,0 +1,198 @@
> [...]
> +        println!("removing unused boot files...");
> +        for path in &self.unused_files {
> +            match fs::remove_file(path) {
> +                Err(err) if err.kind() != io::ErrorKind::NotFound => {
> +                    return Err(err).with_context(|| format!("removing {}", path.display()));
> +                }
> +                _ => {}
> +            }

```suggestion
            if let Err(err) = fs::remove_file(path) && err.kind() != io::ErrorKind::NotFound {
                return Err(err).with_context(|| format!("removing {}", path.display()));
            }
```
