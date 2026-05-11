From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.2.2 -> 2.2.3
Date: Mon, 11 May 2026 01:24:26 +0000
Message-ID: <518902.rc3215900012@nixpkgs.nixlore.dev>
In-Reply-To: <518902.patch.59c787b34169@nixpkgs.nixlore.dev>
References: <518902@nixpkgs.nixlore.dev> <518902.patch.59c787b34169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518902#discussion_r3215900012
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerouting/deps.json b/pkgs/by-name/fr/freerouting/deps.json
> @@ -268,6 +275,9 @@
>     "jar": "sha256-cS9IB2Dt7uSKhDaea+ifarUjdUCLsso74U72Y/cr7jE=",
>     "pom": "sha256-TXE+dTi5Kh15cX6nHPHQI1eoThFFDEbLkuMgee40224="
>    },
> +  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.21": {
> +   "pom": "sha256-ODnXKNfDCaXDaLAnC0S08ceHj/XKXTKpogT6o0kUWdg="
> +  },

`kotlin-stdlib-jdk8/1.8.21` is typically a JAR artifact, but only the POM is recorded here. If this artifact is actually resolved onto a classpath, the missing JAR checksum can cause `fetchDeps` to fail. Please regenerate `deps.json` to capture the full set of artifacts Gradle downloads (or remove the entry if it’s truly never downloaded as a JAR in this build).
