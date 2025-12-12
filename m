From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Fri, 12 Dec 2025 12:09:33 +0000
Message-ID: <466747.c3646230218@nixpkgs.nixlore.dev>
In-Reply-To: <466747@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#issuecomment-3646230218
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great effort! Can you give a bit more context about this:
> 
> > all qbit_manage config options must be defined or it will try to write to the config which will not work if it in the nix store.
> 
> All the available options seem a bit overwhelming at the moment. I'd prefer a set of necessary options and leave the rest for the user to input. But from your description it sounds like this is not an option?

If there are any missing options qbit_manage will try to add them with the default values which results in a crash. I have included setting the entire config to null in which case the user would configure qbit_manage outside of nix, and in this case the config would be writable.

By must be defined I don't mean by the user in their nix configuration, I mean in the module. Values with null in the module can stay as null and they will be written to the file and qbit_manage won't complain.
