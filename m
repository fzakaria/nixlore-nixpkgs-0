From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lasuite-docs: minimal enableNginx configuration has CORS problems
Date: Thu, 14 Aug 2025 07:03:56 +0000
Message-ID: <433567.c3187206351@nixpkgs.nixlore.dev>
In-Reply-To: <433567@nixpkgs.nixlore.dev>
References: <433567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433567#issuecomment-3187206351
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the report !

This is because default settings in Docs always redirect a HTTP connection to a HTTPS one. Hopefully, Docs was [patched](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/la/lasuite-docs/secure_settings.patch) inside NixOS to be able to override those default settings.
You can see what is done here: https://github.com/NixOS/nixpkgs/blob/aa6eab08d9f79f2318b465c0667a1f6600607bab/nixos/tests/web-apps/lasuite-docs.nix#L64-L68
