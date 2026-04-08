From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antlr: respect JAVA_HOME
Date: Wed, 08 Apr 2026 22:31:17 +0000
Message-ID: <507371.c4210116653@nixpkgs.nixlore.dev>
In-Reply-To: <507371@nixpkgs.nixlore.dev>
References: <507371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507371#issuecomment-4210116653
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> while writing the test i noticed that my previous assumption was wrong - antlr 4.13.2 is compiled against java 11 and not java 8. avaiting instructions :-)


Honestly, I'm not quite sure what to do. Checking maven, it seems to be compiled with Java 8, so doesn't have the same problem. Honestly, I think it will be fine, as if you're using antlr in a project, you'll need to run the jars for the runtime libraries with the same jdk as the rest of the project, so I'd imagine you'd have a jdk >11 already in use. What are your thoughts @sarahec? 

Edit: if this is the case though, might be worth making a note in `doc/release-notes` about the change, because there could technically be cases where we're breaking configurations.
