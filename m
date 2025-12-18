From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Thu, 18 Dec 2025 17:58:17 +0000
Message-ID: <470256.c3671455176@nixpkgs.nixlore.dev>
In-Reply-To: <470256@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#issuecomment-3671455176
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering why you would want to change the `dataDir` in the first place?

I keep all my user/persistant data in a separate HDD, since this is my NAS

> When a user decides to set this option on an existing instance, actual will be broken.

That is true, and I actually added a description to reflect that, but that's just expected for any service with user data/state. If you change the place that a program looks for its data without moving its data the program won't find your data. Actual does have a weird second step in order for the moving to work, which is why I mentioned it on the option's description, but other than that it wouldn't even need to be mentioned.

If I change my services.nextcloud.home option without moving anything I definitely don't expect it to keep working either.

> This was intended to some extent

> We probably should not have used mkDefault here and use a proper assignment so users will notice when trying to change this.

> Usually a bind mount should allow you to change the storage location without interfering with the service at all, and would not break when changing locations. 

This seems like a workaround that I'd use for programs that do not support saving user data elsewhere, not for a program that supports this. I was following the Actual documentation and expected it to work, since that's what services.actual.settings's description tells you to do and nowhere it says that some options wouldn't work.

And yes, using mkDefault there is definitely a really weird practice.

> I would like to avoid having a module which breaks when changing options.

I don't really see how having a hidden option that only partially works is better than having a real option that explicitly tells the user what to do tbh?

But even if using the mount workaround I'd say at least the user+group commit should be added, since that's important if you want to properly set permissions to your files and not have actual's folder (or https key) (and ALL its parent directories) chmoded to 777.  (using dynamic users for stuff that deals with stateful data is kinda weird actually)
