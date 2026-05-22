From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fop: add patch to "fix" maven versions
Date: Fri, 22 May 2026 06:30:58 +0000
Message-ID: <522916.c4515804244@nixpkgs.nixlore.dev>
In-Reply-To: <522916@nixpkgs.nixlore.dev>
References: <522916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522916#issuecomment-4515804244
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> currently maven updates results in updated fop plugins/dependencies

Note that this only applies to the dependencies for Maven plugins, not to the actual dependency JARs of `fop`.

Currently an update to the Maven package will break `fop`. Then the `mvnHash` will need to be updated by the maintainers of `fop`.

> this PR proposes to freeze them and not get updates?

This PR proposes to fix (freeze) them to the versions used in the upstream FOP build. That way the `fop` package will more closely track upstream and not use different versions of the plugins when the Nix `maven` package is updated.

> What will be the workflow for updating the (frozen) plugins?

The plugins will only need to be updated when upstream FOP changes. It will mean just updating the versions in the patch file.

> Is the problem with requiring new mvnHash that it's not detected by CI, because it's a cached fixed output derivation? (I think if CI would detect it and say the expected new hash, it'd be fine?)

The problem is that when a `maven` update occurs all packages using Maven via `maven.buildMavenPackage` will fail to build with a failure similar to this one:
```
[INFO] Building H2 Database Engine 2.4.240
[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[WARNING] The POM for org.apache.maven.plugins:maven-resources-plugin:jar:3.4.0 is missing, no dependency information available
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.114 s
[INFO] Finished at: 2026-05-22T01:48:22Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.4.0 or one of its dependencies could not be resolved:
[ERROR] 	Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.4.0 has not been downloaded from it before.
[ERROR] -> [Help 1]
[ERROR] 
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR] 
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException
```
This is because the FOD cached via the `mvnHash` mechanism no longer contains the right versions of the plugins and because the build occurs in "offline mode", it fails.

There are about 40 packages with this issue, so it's making it very difficult to update `fop`.

Note that this patch also applies the `maven-enforcer-plugin` to `require-all-plugin-versions-to-be-set` to prevent unspecified plugin versions.

I suppose the ideal solution would be to submit a PR upstream to have FOP set explicit plugin versions for its currently unversioned plugins (they set versions for some, but not all.)

**Update** The Maven documentation says (in multiple places) this is a "best practice":

* https://maven.apache.org/guides/mini/guide-configuring-plugins.html

> Important Note: Always define the version of each plugin to guarantee build reproducibility. A good practice is to specify each build plugin's version in a <build><pluginManagement/></build> element.

* https://maven.apache.org/enforcer/enforcer-rules/requirePluginVersions.html

> Best Practice is to always define plugin versions!
