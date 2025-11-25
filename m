From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: use official Gradle wrapper
Date: Tue, 25 Nov 2025 18:27:19 +0000
Message-ID: <449037.c3576989119@nixpkgs.nixlore.dev>
In-Reply-To: <449037@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037#issuecomment-3576989119
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving discussion from #453296 here:

There are a couple ways this PR could go, I have to get data on the extent to which the different ways break reverse dependencies (by doing a lot of Java builds):

- **Closest to upstream:** default JAVA_HOME but allow overrides, no structural modifications to Gradle wrapper (so no deleting the -Xms -Xmx options). I was concerned about this potentially resulting in an unwanted Gradle daemon due to --no-daemon in our setup hook, but I'm also not sure _why_ changing the memory settings per https://github.com/gradle/gradle/issues/16110 may result in a daemon even when --no-daemon is requested, or even if it's prevalent, so have to test first.

- **Closest to previous nixpkgs wrapper:** Delete the -Xms and -Xmx options. Same defaulting of JAVA_HOME but we also allow overrides. I gave this a test and I didn't see mass breakage, at least.

I'm inclined based on discussion in #453296 to support override of JAVA_HOME because this is an expected feature alongside GRADLE_OPTS. Since there's discussion of the default JVM options being a misfeature in https://github.com/gradle/gradle/issues/16110 and we weren't prescriptive on JVM args before, I was originally leaning toward option 2 above.
