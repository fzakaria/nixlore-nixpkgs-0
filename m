From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Sat, 21 Nov 2026 05:33:54 +0000
Message-ID: <507286.c7058005726@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-7058005726
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Another used it for complex state. That use case is incompatible with declarative read-only add-ons, so it wasn't packaged.
> 
> IMO, the fact that this can happen is really why I think the current patching approach is kind of a dead end. I'm currently trying to package [Incremento](https://github.com/BaskovicP/Incremento) which also writes a lot of state (e.g. entire databases) in `user_files` and I'm not sure what's the best way forward.
> 
> The worst thing about the current approach is that it's an all-or-nothing and you can't mix stateless plugins with stateful ones. So if your addon can't be packaged...you have to pretty much give up on it.
> 
> Home manager in particular really should've used a more traditional approach of symlinking files to `~/.local/share/Anki2`. This makes it easier to control exactly how much state do you want to let the addon control.

There were good reasons for doing it this way, but if the default add-ons were exposed in nixpkgs, a second Home Manager option of using symlinks could potentially be provided.
Ideally, add-ons should separate state/standard files/config, store most state in the Anki collection, and provide a config option to choose where extra state goes if needed.
