From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antlr: respect JAVA_HOME
Date: Tue, 07 Apr 2026 00:01:04 +0000
Message-ID: <507371.c4195654043@nixpkgs.nixlore.dev>
In-Reply-To: <507371@nixpkgs.nixlore.dev>
References: <507371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507371#issuecomment-4195654043
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What happens if `JAVA_HOME` is an older version of Java, say java 8? Older than antlr was compiled with? I'd almost encourage users to override the `jre` given with their later one, if that works. Does the following work for your use case?
> > ```nix
> > antlr.override {
> >     jre = jre25;
> > }
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > I'm honestly just hesitant to make some script rely on the local environment for it to run, it just seems wrong in nixpkgs.
> 
> a valid point, this is why antlr is compiled against java 8, which was released 12 years ago and is the oldest jdk available in nixpkgs.
> 
> my inspiration here was the maven package, which also respects the user's $JAVA_HOME.
> 
> https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/ma/maven/package.nix#L30

If this is so, then we literally do not have a jre version in nixpkgs that would not run antlr. If you can also apply the changes to `antlr` 3.4 and 3.5 that would be great! Otherwise, everything looks good to me. I'd like testing to ensure that even with jre8/jdk8 as the java_home on a system, that antlr runs sucessfully, if possible?
