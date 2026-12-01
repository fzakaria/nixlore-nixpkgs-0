From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildMavenPackage` with `buildOffline` and `manualMvnArtifacts` introduces unreproducibility
Date: Tue, 01 Dec 2026 10:23:13 +0000
Message-ID: <596041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596041
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something that I've been struggling for quite a while now: my Maven packages all uses the `maven-enforcer-plugin` to ensure reproducibility as mentioned in the manual, but it still sometimes happened that my `mvnHash` broke.

After a bit of investigation, I found that for `buildMavenPackage` with  `buildOffline`, when some `manualMvnArtifacts` are specified, the `mvn dependency:get` command would also download some `maven-metadata-central.xml` files into the output Maven repository. These files were the source of the unreproducibility, as these can change, for example if someone change the display name of a plugin.

I'm not sure what would be the way to go about fixing that.

cc @britter & @flokli by looking at the git log?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596041
