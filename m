From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Mon, 09 Mar 2026 08:04:50 +0000
Message-ID: <497181.c4021888698@nixpkgs.nixlore.dev>
In-Reply-To: <497181@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#issuecomment-4021888698
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux failure logs
```
pkl-lsp> FAILURE: Build failed with an exception.
pkl-lsp> 
pkl-lsp> * What went wrong:
pkl-lsp> A problem occurred configuring root project 'pkl-lsp'.
pkl-lsp> > Could not create task ':test'.
pkl-lsp>    > Could not resolve all files for configuration ':pklCli'.
pkl-lsp>       > Could not find org.pkl-lang:pkl-cli-linux-aarch64:0.31.0.
pkl-lsp>         Searched in the following locations:
pkl-lsp>           - https://repo.maven.apache.org/maven2/org/pkl-lang/pkl-cli-linux-aarch64/0.31.0/pkl-cli-linux-aarch64-0.31.0.pom
pkl-lsp>         Required by:
pkl-lsp>             root project 'pkl-lsp'
pkl-lsp> 
pkl-lsp> * Try:
pkl-lsp> > If the artifact you are trying to retrieve can be found in the repository but without metadata in 'Maven POM' format, you need to adjust the 'metadataSources { ... }' of the repository declaration.
```
the equivalent issue happened on `x86_64-darwin` and `aarch64-darwin`

note that this is happening during `gradle test` in `postInstallCheck`
