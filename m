From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: Add Java crypto module for ECC HTTPS
Date: Mon, 01 Dec 2025 16:27:08 +0000
Message-ID: <465985.c3597514552@nixpkgs.nixlore.dev>
In-Reply-To: <465985@nixpkgs.nixlore.dev>
References: <465985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465985#issuecomment-3597514552
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I still don't understand, why is a language server having relationship with your global proxy? Shouldn't it just connect to your local editor?

@Aleksanaa 
In my case the following happens: When I open a xml file in Neovim it starts the lemminx language server and lemminx then downloads the used schemas inside the xml to a cache. E.g. if you open a `pom.xml` file it will download the `xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/maven-v4_0_0.xsd"` to `~/.lemminx/cache/http/maven.apache.org/maven-v4_0_0.xsd`. This download needs to go through my proxy and since my proxy is using elliptic curves to verify the ssl connection, the `jdk.crypto.ec` java module is needed because it provides the elliptic curves implementation in Java. Does that help?
