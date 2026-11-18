From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Wed, 18 Nov 2026 20:39:46 +0000
Message-ID: <560397.c6990981637@nixpkgs.nixlore.dev>
In-Reply-To: <560397@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#issuecomment-6990981637
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also cannot get the package to build. A missing dep seems to be the problem:
> 
> ```
> * What went wrong:
> Plugin [id: 'org.gradle.kotlin.kotlin-dsl', version: '6.7.13'] was not found in any of the following sources:
> 
> - Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
> - Included Builds (No included builds contain this plugin)
> - Plugin Repositories (could not resolve plugin artifact 'org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.7.13')
>   Searched in the following repositories:
>     Gradle Central Plugin Repository
> ```

This is an issue I encounter quite frequently due to being unable to lock gradle's dependencies. `mitmCache` deals with this by figuring out where gradle gets the dependencies from, i think. The fix to that is literally just updating the `deps.json`.

Now, another problem is that upstream does not use tags for the `android.jar` and therefore the version `1.0.0` changes quite frequently.
