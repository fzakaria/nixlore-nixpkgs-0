From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atac: 0.22.0 -> 0.22.1
Date: Fri, 16 Jan 2026 08:02:38 +0000
Message-ID: <453082.c3758657342@nixpkgs.nixlore.dev>
In-Reply-To: <453082@nixpkgs.nixlore.dev>
References: <453082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453082#issuecomment-3758657342
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Julien-cpsn , do you plan to push a new release any time soon?

I tried adding the shell completions but ran into an issue -  i have to call `atac completions <shell>` in `postInstall`, but in the latest published release, in `App::new` here https://github.com/Julien-cpsn/ATAC/blob/v0.22.1/src/app/app.rs#L225-L226

we have
```rust
            #[cfg(feature = "clipboard")]
            clipboard: Clipboard::new()?,
```
but on main this is changed to
```rust
            #[cfg(feature = "clipboard")]
            clipboard: Clipboard::new().ok(),
```
in the nix build sandbox, the clipboard wont be available so it ends up with this error from arboard: `Error: Unknown error while interacting with the clipboard: X11 server connection timed out because it was unreachable` (looks like that comes from here https://github.com/1Password/arboard/blob/223f4efc7a976ce403d6b74c0333833e092ed7b0/src/platform/linux/x11.rs#L143-L145)

there are 3 options basically:
- i wait for new release and add the completions with the update (ideal if release is planned for soon anyways)
- i patch it for the nix build to gracefully handle that failure (depends how many places would need to handle clipboard suddenly being optional lol)
- i just disable clipboard feature entirely in the nix build (seems bad)
