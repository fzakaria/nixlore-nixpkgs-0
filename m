From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.{clion,datagrip,goland,jetbrains-{gateway,mps},rider,ruby-mine,rust-rover,webstorm}: -> latest
Date: Wed, 18 Nov 2026 05:47:08 +0000
Message-ID: <589747.c6970302911@nixpkgs.nixlore.dev>
In-Reply-To: <589747@nixpkgs.nixlore.dev>
References: <589747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589747#issuecomment-6970302911
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We just disucssed this on Matrix. JetBrains has added these dependencies to "fix" a security issue of their own (Node2Shell; CVE-2026-111497) which they also didn't bother listing here: https://www.jetbrains.com/privacy-security/issues-fixed/?product=CLion

From the updates.xml (only mentioned for CLion explicitly):
```xml
<build number="263.7307" version="2026.3.0.1" releaseDate="20261105" fullNumber="263.7307.257">
<message>
<p>The bundled .NET runtime has been updated to version 10.0.14 to address CVE-2026-111497.</p> <p>Please try this build, share your feedback, and report any issues to our <a href="https://youtrack.jetbrains.com/issues/CPP/">issue tracker</a>.</p> <p>Thank you for using CLion!</p>
</message>

<build number="262.12573" version="2026.2.5" releaseDate="20260716" fullNumber="262.12573.12">
<message>
<p>The bundled .NET runtime has been updated to version 10.0.14 to address CVE-2026-111497.</p> <p>Please try this build, share your feedback, and report any issues to our <a href="https://youtrack.jetbrains.com/issues/CPP/">issue tracker</a>.</p> <p>Thank you for using CLion!</p>
</message>
```
(Although this also doesn't mention the new dependencies explicitly, so it's possible it's unrelated, but IMO unlikely).

Unfortunately we really can not re-introduce these old packages, they also have open security issues, so the only short-term solution would be IMO to mark CLion and Rider als insecure. I would appreciate if somebody would try to reach out to JetBrains, after my last attempts/experiences, I'm currently not really willing to try that.

See this Matrix discussion for more details:

https://matrix.to/#/!ATURSDtpSAgOTfvtbq:lossy.network/$-cJYZigrg9NSGx9CWYAj6aRyn0Eb8mIl3fl3iJb-dcQ?via=nixos.org&via=matrix.org&via=tchncs.de
(in #security-discuss:nixos.org)
