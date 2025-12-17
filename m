From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Wed, 17 Dec 2025 19:06:27 +0000
Message-ID: <470256.c3666766586@nixpkgs.nixlore.dev>
In-Reply-To: <470256@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#issuecomment-3666766586
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR fixes the settings.dataDir option, which previously had no effect

This was intended to some extent, since a lot of stuff will break when we make this configurable. When a user decides to set this option on an existing instance, actual will be broken. I would like to avoid having a module which breaks when changing options.

We probably should not have used `mkDefault` here and use a proper assignment so users will notice when trying to change this.

I'm wondering why you would want to change the `dataDir` in the first place? Usually a bind mount should allow you to change the storage location without interfering with the service at all, and would not break when changing locations. Is there something else that requires changing the `dataDir` which I am missing?
