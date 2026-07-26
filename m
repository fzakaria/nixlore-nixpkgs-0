From: "filips123" <filips123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: using withPlugins fails update on new caddy version
Date: Sun, 26 Jul 2026 09:09:56 +0000
Message-ID: <450289.c5082846067@nixpkgs.nixlore.dev>
In-Reply-To: <450289@nixpkgs.nixlore.dev>
References: <450289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450289#issuecomment-5082846067
X-GitHub-Login: filips123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some way how the hashes could be stored for example in `flake.lock` and updated automatically with `nix flake update`?

Hardcoding hashes along with the normal config doesn't seem like a good way, as they kinda represent different stages of config, and if the hash could be updated automatically along with other flake inputs, this would solve the problem of changing hashes as the hashes would update automatically when nixpkgs is updated (or when a plugin is added/changed).

Possibly, specific plugins may also have to be declared as flake inputs. The easy way of just specifying those plugins as inputs probably won't work, as it wouldn't include all transitive dependencies, and manually declaring all of them would be too much work, but maybe there is some way all dependencies could be automatically included?
