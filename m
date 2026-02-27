From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firebase-tools: note: candidate expects 1 argument, 4 provided
Date: Fri, 27 Feb 2026 20:45:39 +0000
Message-ID: <478586.c3975014056@nixpkgs.nixlore.dev>
In-Reply-To: <478586@nixpkgs.nixlore.dev>
References: <478586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478586#issuecomment-3975014056
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What can we do as next steps here? Happy to help but unsure how.
> 
> I've sent the bug upstream and they have someone assigned to fix it. It takes more than overriding one dependency (there's core code in firebase-tools that assumes the older re2) so we're stuck waiting.

I don't know how (I didn't look), but this has been working for me in an overlay. 

```
  firebase-tools = prev.firebase-tools.override {
    buildNpmPackage = prev.buildNpmPackage.override {
      nodejs = prev.nodejs_22;
    };
  };
```
