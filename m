From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redland-wayland: init at 0.1.0
Date: Tue, 30 Sep 2025 03:59:24 +0000
Message-ID: <447349.r3282483545@nixpkgs.nixlore.dev>
In-Reply-To: <447349@nixpkgs.nixlore.dev>
References: <447349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447349#pullrequestreview-3282483545
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So this does built, i skimmed the source and saw nothing suspicous, but i have an issue with it. 

Currently its default behavior is to use GeoClue, but GeoClue is not a dependency of this package at all. So without extra arguments, which i would consider an alternative way of using it, it will literally not work. 

> Resolving location via GeoClue...
Error: GeoClue failed
>
> Caused by:
    org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
    
In my opinion at least, it needs to either depend on everything it needs to run out of the box without extra options, or alternatively needs some code change to use another method if GeoClue isnt available instead of just crashing.
