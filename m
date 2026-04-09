From: "gkaganov" <gkaganov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antlr: respect JAVA_HOME
Date: Thu, 09 Apr 2026 19:56:19 +0000
Message-ID: <507371.c4217115767@nixpkgs.nixlore.dev>
In-Reply-To: <507371@nixpkgs.nixlore.dev>
References: <507371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507371#issuecomment-4217115767
X-GitHub-Login: gkaganov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > i would like to add that making this change will not make antlr unusable for users of jdk 8 - they will simply have to override the jre or the install phase, just like jdk 25 users do right now. so for consistency i think this is still the overall better default.
> 
> No. If you can override to solve your specific issue, then that's what you do. You don't force existing users to override just to preserve compatibility.
> 
> It sounds like you're using `grun` with a compiled parser that links with newer JAR files. If you're using it for its test framework, you can override `jre` in the derivation to run your code (or you can migrate to ordinary unit tests as recommended.) If you're debugging your grammar, you can use `antlr4-parse` which operates on the grammar itself and which shouldn't worry about foreign JAR files.
> 
> Your analogy with Maven is flawed. Maven downloads and executes arbitrary JAR files. Antlr does not. If you need a later runtime to execute your tests via `grun`, you should override the JRE for your own use.

i would like to clarify that this is not about solving any specific issue i have. i have already overridden antlr and using it successfully with jdk25. this is about following the principle of least astonishment.
