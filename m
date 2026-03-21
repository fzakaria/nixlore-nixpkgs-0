From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-settings-daemon: can't build due to duplicate git source
Date: Sat, 21 Mar 2026 23:25:06 +0000
Message-ID: <501981.c4104822421@nixpkgs.nixlore.dev>
In-Reply-To: <501981@nixpkgs.nixlore.dev>
References: <501981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501981#issuecomment-4104822421
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is due to multiple dependencies having `source = "git+https://github.com/pop-os/dbus-settings-bindings#<commit>"` at different commit hashes. This builds fine if they all have the same commit. It seems like this is something that `cargoBuildHook` should support.
