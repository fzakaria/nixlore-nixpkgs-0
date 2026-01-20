From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tor: Issue with unix-socket targeting onion services.
Date: Tue, 20 Jan 2026 15:34:09 +0000
Message-ID: <481673.c3773489749@nixpkgs.nixlore.dev>
In-Reply-To: <481673@nixpkgs.nixlore.dev>
References: <481673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481673#issuecomment-3773489749
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I agree that `JoinsNamespaceOf` is a possible solution to this issue. However, I don't think it is reasonable to force it onto people.

Currently it would only share mount namespaces but
1. That is basically an implementation detail.
2. I don't want to share my nginx mount namespaces with Tor, I think  other people would have other use case problems.
3. Even if Tor doesn't enable any of these namespaces it doesn't mean that the other service that would be joined in doesn't. Possibly breaking Tor's functionality.

Also if we just want to share mount namespaces it seems much easier to just bind the mount path than requiring a full namespace merge. Even just forcing the name mount namespace seems like dramatic overkill for being able to access a single file IMHO. This isn't the solution I would apply in my configs.

So I don't think we can apply `JoinsNamespaceOf` automatically. We just don't know enough about the other services that will be joined in. But it is a valuable tool for the "letting the user deal with it" approach.
