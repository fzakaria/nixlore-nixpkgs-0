From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Sat, 13 Jun 2026 20:38:59 +0000
Message-ID: <506152.c4699726364@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4699726364
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news: I finally got the installer to produce the final `tar.gz` for IDEA. I'm now cleaning up and will have to test PyCharm.

Currently the installer still needs the maven artifacts file and the path to Kotlin, I'm currently trying to build without that, because also having to still provide all that AND the Bazel vendor dir is just such a waste of resources, but it might be that Bazel only really builds jps and then everything else is still done by jps, including the Maven download for the final IDE. If that's the case I really hope they get rid of jps eventually, because wow that's a lot of overhead.

But yeah, still in the middle of experimenting with that right now...

Edit: Yeah, looking at the upstream build log, it does in fact download some files from a Maven repo, even though all Jars are also already in the Bazel vendor dir. That's super unfortunate, but my guess is they'll eventually move entirely to Bazel. For now this means we are stuck with also having to keep the copy of the maven repo. So wasteful...

```
2026-06-04T11:15:10.9371932Z  * Downloading https://cache-redirector.jetbrains.com/repo.maven.apache.org/maven2/org/apache/maven/archetype/archetype-catalog/2.2/archetype-catalog-2.2.jar
2026-06-04T11:15:10.9373580Z  * Downloading https://cache-redirector.jetbrains.com/repo.maven.apache.org/maven2/org/apache/maven/shared/maven-dependency-tree/1.2/maven-dependency-tree-1.2.jar
2026-06-04T11:15:10.9375201Z  * Downloading https://cache-redirector.jetbrains.com/repo.maven.apache.org/maven2/org/sonatype/nexus/nexus-indexer-artifact/1.0.1/nexus-indexer-artifact-1.0.1.jar
2026-06-04T11:15:10.9376657Z  * Downloading https://cache-redirector.jetbrains.com/repo.maven.apache.org/maven2/org/apache/lucene/lucene-core/2.4.1/lucene-core-2.4.1.jar
2026-06-04T11:15:10.9378112Z  * Downloading https://cache-redirector.jetbrains.com/repo.maven.apache.org/maven2/org/apache/maven/archetype/archetype-descriptor/2.2/archetype-descriptor-2.2.jar
2026-06-04T11:15:10.9379648Z  * Downloading https://cache-redirector.jetbrains.com/repo.maven.apache.org/maven2/org/apache/maven/archetype/archetype-common/2.2/archetype-common-2.2.jar
2026-06-04T11:15:10.9380812Z  * Downloading https://cache-redirector.jetbrains.com/repo.maven.apache.org/maven2/org/sonatype/nexus/nexus-indexer/3.0.4/nexus-indexer-3.0.4.jar
2026-06-04T11:15:11.1049688Z  * Downloading https://cache-redirector.jetbrains.com/repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-core/2.16.0/jackson-core-2.16.0.jar
``` 

Though it's only these few, so I think this may actually just be some kind of bug and I wonder if I just hardcode some copy commands and get rid of the maven artifacts files after all...
