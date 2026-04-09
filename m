From: "gkaganov" <gkaganov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antlr: respect JAVA_HOME
Date: Thu, 09 Apr 2026 19:52:15 +0000
Message-ID: <507371.c4217094942@nixpkgs.nixlore.dev>
In-Reply-To: <507371@nixpkgs.nixlore.dev>
References: <507371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507371#issuecomment-4217094942
X-GitHub-Login: gkaganov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's take a step back here. What is failing in your workflow (and please be specific as if you're reporting a bug)?
> 
> We need to be extra cautious as you're proposing a potential breaking change for all users.

in jvm-based tooling, users expect binaries to respect the JAVA_HOME environment variable when locating the jdk/jre.

in nix, packages often ship their own runtime dependencies and this works fine for tools that:

- don’t interact with existing jvm bytecode (e.g. linters), or
- fully manage their own bytecode (e.g. compilers)

however, tools that do interact with existing bytecode (e.g. build tools) must respect JAVA_HOME, as users rely on controlling the target/runtime java version.

### expected behavior
antlr and grun should respect JAVA_HOME, since they operate on jvm bytecode and fall into the second category.

### actual behavior
they ignore JAVA_HOME and instead use their bundled runtime, behaving like tools in the first category.

### impact
this can lead to unexpected crashes (happened to me since i use jdk25)

### proposed change
make antlr and grun respect JAVA_HOME so they behave consistently with other jvm tooling in this category.

### consequences
users of jdk8 will need to adjust their workflow. when installing a jdk11 tool while having jdk8 in JAVA_HOME users _expect_ it to crash because this is how it java tools work
