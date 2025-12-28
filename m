From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] footage: don't build on darwin
Date: Sun, 28 Dec 2025 17:44:51 +0000
Message-ID: <471127.c3694915784@nixpkgs.nixlore.dev>
In-Reply-To: <471127@nixpkgs.nixlore.dev>
References: <471127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471127#issuecomment-3694915784
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You still didn't answer my question: Have you tested on darwin to ensure it didn't work, or have you found any notice from upstream that support for darwin was unintended?
> 
> > [This line](https://gitlab.com/adhami3310/Footage/-/blob/v1.3.2/Cargo.toml?ref_type=tags#L20) pulls in the `gdk4-x11` crate which from what I understand does not work on macOS. I am a bit out of my depth...
> 
> Cargo.lock is universal and it gets the same result on every platform. That also means it will pull in all dependencies.

Sorry, I didn't do a good job of explaining myself. The `ashpd` crate is [Linux only](https://github.com/bilelmoussaoui/ashpd/issues/225#issuecomment-2254228953) and is a dependency of Footage (not sure if it could be removed, but that's a question for upstream). Footage fails to buil on macOS because at some point it can't find the [`gtk4-x11`](https://github.com/gtk-rs/gtk4-rs/blob/main/gdk4-x11/sys/Cargo.toml#L32) system dependency ([Hydra logs](https://hydra.nixos.org/build/315945663/log)). It looks like support for darwin is indeed not intended.
