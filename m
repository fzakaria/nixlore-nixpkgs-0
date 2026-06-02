From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendataloader-pdf: Update mvnHash
Date: Tue, 02 Jun 2026 20:27:49 +0000
Message-ID: <523611.c4606742078@nixpkgs.nixlore.dev>
In-Reply-To: <523611@nixpkgs.nixlore.dev>
References: <523611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523611#issuecomment-4606742078
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a third hash value not equal to the old or new hash in the commit  https://github.com/NixOS/nixpkgs/pull/523611/changes/89148f09c44861d7e4a71c889864097e484e909c

I ran nix-shell -p opendataloader-pdf  and got this output at the end:

```
[INFO] Downloading from vera-dev: https://artifactory.openpreservation.org/artifactory/vera-dev/org/vafer/jdependency/2.15/jdependency-2.15.jar
[INFO] Downloading from vera-dev: https://artifactory.openpreservation.org/artifactory/vera-dev/org/codehaus/plexus/plexus-utils/3.6.0/plexus-utils-3.6.0.jar
[INFO] Downloading from central: https://repo.maven.apache.org/maven2/org/ow2/asm/asm-commons/9.9.1/asm-commons-9.9.1.jar
[INFO] Downloading from central: https://repo.maven.apache.org/maven2/org/ow2/asm/asm-tree/9.9.1/asm-tree-9.9.1.jar
[INFO] Downloading from central: https://repo.maven.apache.org/maven2/org/jdom/jdom2/2.0.6.1/jdom2-2.0.6.1.jar
[INFO] Downloading from central: https://repo.maven.apache.org/maven2/org/vafer/jdependency/2.15/jdependency-2.15.jar
[INFO] Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-utils/3.6.0/plexus-utils-3.6.0.jar
[INFO] Downloaded from central: https://repo.maven.apache.org/maven2/org/ow2/asm/asm-commons/9.9.1/asm-commons-9.9.1.jar (75 kB at 421 kB/s)
[INFO] Downloaded from central: https://repo.maven.apache.org/maven2/org/ow2/asm/asm-tree/9.9.1/asm-tree-9.9.1.jar (52 kB at 177 kB/s)
[INFO] Downloaded from central: https://repo.maven.apache.org/maven2/org/vafer/jdependency/2.15/jdependency-2.15.jar (488 kB at 1.6 MB/s)
[INFO] Downloaded from central: https://repo.maven.apache.org/maven2/org/jdom/jdom2/2.0.6.1/jdom2-2.0.6.1.jar (328 kB at 1.0 MB/s)
[INFO] Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-utils/3.6.0/plexus-utils-3.6.0.jar (272 kB at 335 kB/s)
[INFO] Dependency-reduced POM written at: /build/source/java/opendataloader-pdf-cli/dependency-reduced-pom.xml
[WARNING] okio-3.6.0.jar, okio-jvm-3.6.0.jar define 1 overlapping resource: 
[WARNING]   - META-INF/okio.kotlin_module
[WARNING] maven-shade-plugin has detected that some files are
[WARNING] present in two or more JARs. When this happens, only one
[WARNING] single version of the file is copied to the uber jar.
[WARNING] Usually this is not harmful and you can skip these warnings,
[WARNING] otherwise try to manually exclude artifacts based on
[WARNING] mvn dependency:tree -Ddetail=true and the above output.
[WARNING] See https://maven.apache.org/plugins/maven-shade-plugin/
[INFO] Replacing original artifact with shaded artifact.
[INFO] ------------------------------------------------------------------------
[INFO] Reactor Summary for OpenDataLoader PDF 0.0.0:
[INFO] 
[INFO] OpenDataLoader PDF ................................. SUCCESS [  0.001 s]
[INFO] OpenDataLoader PDF Core ............................ SUCCESS [06:16 min]
[INFO] OpenDataLoader PDF CLI ............................. SUCCESS [  9.300 s]
[INFO] ------------------------------------------------------------------------
[INFO] BUILD SUCCESS
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  06:25 min
[INFO] Finished at: 2026-06-02T20:21:04Z
[INFO] ------------------------------------------------------------------------
buildPhase completed in 6 minutes 26 seconds
Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/dhqg09r113imx8q9yyhiw7z9a3wplx78-maven-deps-opendataloader-pdf-2.2.1.drv':
         specified: sha256-op4c5bHt2TY3+aq9oBOhzpyay9Yajo4/Btm0Pscyvzk=
            got:    sha256-wBPJla0t8i/Zkjqcr45Z6Sl/h4fiNfaP7X+fuWYanx4=
error: Cannot build '/nix/store/dh79pvx5xrgx6sqigrb489vg41w2ibf7-opendataloader-pdf-2.2.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k05hpsdycq8xwdzc7qadckh11iw6mj9l-opendataloader-pdf-2.2.1
error: Build failed due to failed dependency

```
