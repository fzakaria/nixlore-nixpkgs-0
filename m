From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Wed, 28 Oct 2026 18:54:06 +0000
Message-ID: <507286.c6477794761@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-6477794761
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another used it for complex state. That use case is incompatible with declarative read-only add-ons, so it wasn't packaged.

IMO, the fact that this can happen is really why I think the current patching approach is kind of a dead end. I'm currently trying to package [Incremento](https://github.com/BaskovicP/Incremento) which also writes a lot of state (e.g. entire databases) in `user_files` and I'm not sure what's the best way forward.

The worst thing about the current approach is that it's an all-or-nothing and you can't mix stateless plugins with stateful ones. So if your addon can't be packaged...you have to pretty much give up on it.

Home manager in particular really should've used a more traditional approach of symlinking files to `~/.local/share/Anki2`. This makes it easier to control exactly how much state do you want to let the addon control.
