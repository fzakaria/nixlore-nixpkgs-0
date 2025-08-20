From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Wed, 20 Aug 2025 05:53:39 +0000
Message-ID: <433363.rc2287054527@nixpkgs.nixlore.dev>
In-Reply-To: <433363.rc2275579845@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.rc2275579845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2287054527
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = pname;
> +    rev = "${version}";
> +    # FIXME: I didn't realize how to get the sha256 hash for the source
> +    sha256 = null;
> +  };
> +
> +  # FIXME: I didn't realize how to get the sha256 hash for maven
> +  mvnHash = null;

Thanks for the help. I tried that but it doesn't build at all when changing the value from `null -> ""`:

```sh
$ cat pkgs/by-name/oh/ohsome-planet/package.nix | grep mvnHash
  # If I try to use mvnHash = lib.fakeHash, it fails with:
  mvnHash = "";
$ nix-build -A ohsome-planet
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
these 2 derivations will be built:
  /nix/store/hal4x4xnn3vqfd2yrrf47s5hv2628rxz-ohsome-planet-1.1.0-maven-deps.drv
  /nix/store/1ywl6gwbz5kf8ssk8lvsxw7gx7pyr8zb-ohsome-planet-1.1.0.drv
building '/nix/store/hal4x4xnn3vqfd2yrrf47s5hv2628rxz-ohsome-planet-1.1.0-maven-deps.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/nsjik89v1p6xjy0hnllja8jr4vp84v5g-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Owner: C=ES, O=ACCV, OU=PKIACCV, CN=ACCVRAIZ1
Issuer: C=ES, O=ACCV, OU=PKIACCV, CN=ACCVRAIZ1
Serial number: 5ec3b7a6437fa4e0
Valid from: Thu May 05 09:37:37 UTC 2011 until: Tue Dec 31 09:37:37 UTC 2030
Certificate fingerprints:
         SHA1: 93:05:7A:88:15:C6:4F:CE:88:2F:FA:91:16:52:28:78:BC:53:64:17
         SHA256: 9A:6E:C0:12:E1:A7:DA:9D:BE:34:19:4D:47:8A:D7:C0:DB:18:22:FB:07:1D:F1:29:81:49:6E:D1:04:38:41:13
Signature algorithm name: SHA1withRSA (weak)
Subject Public Key Algorithm: 4096-bit RSA key
Version: 3

Extensions:

#1: ObjectId: 1.3.6.1.5.5.7.1.1 Criticality=false
AuthorityInfoAccess [
  [
   accessMethod: caIssuers
   accessLocation: URIName: http://www.accv.es/fileadmin/Archivos/certificados/raizaccv1.crt
,
   accessMethod: ocsp
   accessLocation: URIName: http://ocsp.accv.es
]
]

#2: ObjectId: 2.5.29.35 Criticality=false
AuthorityKeyIdentifier [
KeyIdentifier [
0000: D2 87 B4 E3 DF 37 27 93   55 F6 56 EA 81 E5 36 CC  .....7'.U.V...6.
0010: 8C 1E 3F BD                                        ..?.
]
]

#3: ObjectId: 2.5.29.19 Criticality=true
BasicConstraints:[
  CA:true
  PathLen: no limit
]

#4: ObjectId: 2.5.29.31 Criticality=false
CRLDistributionPoints [
  [DistributionPoint:
     [URIName: http://www.accv.es/fileadmin/Archivos/certificados/raizaccv1_der.crl]
]]

#5: ObjectId: 2.5.29.32 Criticality=false
CertificatePolicies [
  [CertificatePolicyId: [2.5.29.32.0]
[PolicyQualifierInfo: [
  qualifierID: 1.3.6.1.5.5.7.2.2
  qualifier: 0000: 30 82 01 14 1E 82 01 10   00 41 00 75 00 74 00 6F  0........A.u.t.o
0010: 00 72 00 69 00 64 00 61   00 64 00 20 00 64 00 65  .r.i.d.a.d. .d.e
0020: 00 20 00 43 00 65 00 72   00 74 00 69 00 66 00 69  . .C.e.r.t.i.f.i
0030: 00 63 00 61 00 63 00 69   00 F3 00 6E 00 20 00 52  .c.a.c.i...n. .R
0040: 00 61 00 ED 00 7A 00 20   00 64 00 65 00 20 00 6C  .a...z. .d.e. .l
0050: 00 61 00 20 00 41 00 43   00 43 00 56 00 20 00 28  .a. .A.C.C.V. .(
0060: 00 41 00 67 00 65 00 6E   00 63 00 69 00 61 00 20  .A.g.e.n.c.i.a.
0070: 00 64 00 65 00 20 00 54   00 65 00 63 00 6E 00 6F  .d.e. .T.e.c.n.o
0080: 00 6C 00 6F 00 67 00 ED   00 61 00 20 00 79 00 20  .l.o.g...a. .y.
0090: 00 43 00 65 00 72 00 74   00 69 00 66 00 69 00 63  .C.e.r.t.i.f.i.c
00A0: 00 61 00 63 00 69 00 F3   00 6E 00 20 00 45 00 6C  .a.c.i...n. .E.l
00B0: 00 65 00 63 00 74 00 72   00 F3 00 6E 00 69 00 63  .e.c.t.r...n.i.c
00C0: 00 61 00 2C 00 20 00 43   00 49 00 46 00 20 00 51  .a.,. .C.I.F. .Q
00D0: 00 34 00 36 00 30 00 31   00 31 00 35 00 36 00 45  .4.6.0.1.1.5.6.E
00E0: 00 29 00 2E 00 20 00 43   00 50 00 53 00 20 00 65  .)... .C.P.S. .e
00F0: 00 6E 00 20 00 68 00 74   00 74 00 70 00 3A 00 2F  .n. .h.t.t.p.:./
0100: 00 2F 00 77 00 77 00 77   00 2E 00 61 00 63 00 63  ./.w.w.w...a.c.c
0110: 00 76 00 2E 00 65 00 73                            .v...e.s

], PolicyQualifierInfo: [
  qualifierID: 1.3.6.1.5.5.7.2.1
  qualifier: 0000: 16 24 68 74 74 70 3A 2F   2F 77 77 77 2E 61 63 63  .$http://www.acc
0010: 76 2E 65 73 2F 6C 65 67   69 73 6C 61 63 69 6F 6E  v.es/legislacion
0020: 5F 63 2E 68 74 6D                                  _c.htm

]]  ]
]

#6: ObjectId: 2.5.29.15 Criticality=true
KeyUsage [
  Key_CertSign
  Crl_Sign
]

#7: ObjectId: 2.5.29.17 Criticality=false
SubjectAlternativeName [
  RFC822Name: accv@accv.es
]

#8: ObjectId: 2.5.29.14 Criticality=false
SubjectKeyIdentifier [
KeyIdentifier [
0000: D2 87 B4 E3 DF 37 27 93   55 F6 56 EA 81 E5 36 CC  .....7'.U.V...6.
0010: 8C 1E 3F BD                                        ..?.
]
]


Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.

Trust this certificate? [no]:  Certificate was added to keystore
[INFO] Scanning for projects...
Downloading from heigit-nexus-public: https://nexus.heigit.org/repository/maven-public/org/heigit/ohsome/ohsome-parent/2.14.0/ohsome-parent-2.14.0.pom
Downloading from central: https://repo.maven.apache.org/maven2/org/heigit/ohsome/ohsome-parent/2.14.0/ohsome-parent-2.14.0.pom
[ERROR] [ERROR] Some problems were encountered while processing the POMs:
[FATAL] Non-resolvable parent POM for org.heigit.ohsome:ohsome-planet:1.1.0: The following artifacts could not be resolved: org.heigit.ohsome:ohsome-parent:pom:2.14.0 (absent): Could not transfer artifact org.heigit.ohsome:ohsome-parent:pom:2.14.0 from/to heigit-nexus-public (https://nexus.heigit.org/repository/maven-public/): PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target and 'parent.relativePath' points at wrong local POM @ line 5, column 13
 @
[ERROR] The build could not read 1 project -> [Help 1]
[ERROR]
[ERROR]   The project org.heigit.ohsome:ohsome-planet:1.1.0 (/private/tmp/nix-build-ohsome-planet-1.1.0-maven-deps.drv-0/source/pom.xml) has 1 error
[ERROR]     Non-resolvable parent POM for org.heigit.ohsome:ohsome-planet:1.1.0: The following artifacts could not be resolved: org.heigit.ohsome:ohsome-parent:pom:2.14.0 (absent): Could not transfer artifact org.heigit.ohsome:ohsome-parent:pom:2.14.0 from/to heigit-nexus-public (https://nexus.heigit.org/repository/maven-public/): PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target and 'parent.relativePath' points at wrong local POM @ line 5, column 13 -> [Help 2]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/ProjectBuildingException
[ERROR] [Help 2] http://cwiki.apache.org/confluence/display/MAVEN/UnresolvableModelException

error: builder for '/nix/store/hal4x4xnn3vqfd2yrrf47s5hv2628rxz-ohsome-planet-1.1.0-maven-deps.drv' failed with exit code 1;
       last 25 log lines:
       > ]
       >
       >
       > Warning:
       > The input uses the SHA1withRSA signature algorithm which is considered a security risk.
       >
       > Trust this certificate? [no]:  Certificate was added to keystore
       > [INFO] Scanning for projects...
       > Downloading from heigit-nexus-public: https://nexus.heigit.org/repository/maven-public/org/heigit/ohsome/ohsome-parent/2.14.0/ohsome-parent-2.14.0.pom
       > Downloading from central: https://repo.maven.apache.org/maven2/org/heigit/ohsome/ohsome-parent/2.14.0/ohsome-parent-2.14.0.pom
       > [ERROR] [ERROR] Some problems were encountered while processing the POMs:
       > [FATAL] Non-resolvable parent POM for org.heigit.ohsome:ohsome-planet:1.1.0: The following artifacts could not be resolved: org.heigit.ohsome:ohsome-parent:pom:2.14.0 (absent): Could not transfer artifact org.heigit.ohsome:ohsome-parent:pom:2.14.0 from/to heigit-nexus-public (https://nexus.heigit.org/repository/maven-public/): PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target and 'parent.relativePath' points at wrong local POM @ line 5, column 13
       >  @
       > [ERROR] The build could not read 1 project -> [Help 1]
       > [ERROR]
       > [ERROR]   The project org.heigit.ohsome:ohsome-planet:1.1.0 (/private/tmp/nix-build-ohsome-planet-1.1.0-maven-deps.drv-0/source/pom.xml) has 1 error
       > [ERROR]     Non-resolvable parent POM for org.heigit.ohsome:ohsome-planet:1.1.0: The following artifacts could not be resolved: org.heigit.ohsome:ohsome-parent:pom:2.14.0 (absent): Could not transfer artifact org.heigit.ohsome:ohsome-parent:pom:2.14.0 from/to heigit-nexus-public (https://nexus.heigit.org/repository/maven-public/): PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target and 'parent.relativePath' points at wrong local POM @ line 5, column 13 -> [Help 2]
       > [ERROR]
       > [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
       > [ERROR] Re-run Maven using the -X switch to enable full debug logging.
       > [ERROR]
       > [ERROR] For more information about the errors and possible solutions, please read the following articles:
       > [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/ProjectBuildingException
       > [ERROR] [Help 2] http://cwiki.apache.org/confluence/display/MAVEN/UnresolvableModelException
       >
       For full logs, run:
         nix log /nix/store/hal4x4xnn3vqfd2yrrf47s5hv2628rxz-ohsome-planet-1.1.0-maven-deps.drv
error: 1 dependencies of derivation '/nix/store/1ywl6gwbz5kf8ssk8lvsxw7gx7pyr8zb-ohsome-planet-1.1.0.drv' failed to build
```
