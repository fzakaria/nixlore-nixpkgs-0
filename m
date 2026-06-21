From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.*-oss: 2025.3.* -> 2026.1.*; migrate build process to bazel_8
Date: Sun, 21 Jun 2026 06:20:29 +0000
Message-ID: <531637.c4761114940@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637#issuecomment-4761114940
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately you are not doing something wrong, the hashes have actually changed. That's bad.

For both the following changed:
- `repo_cache/content_addressable/sha256/e391ba2a2e9e012b337f2adcdc68cd64dc0b3247fd703b9607d5341c4392ce84/file` was removed (2.1MB)
- `repo_cache/content_addressable/sha256/cc708f98600a326e81fd5aaa0673fb019bf603d16c51648a00341b95a8374d05/file` was added (2.1MB)

The file is a JSON file. It's some sort of go sources list? It seems new versions were added. @boltzmannrain any idea what we could do about that?

diff
```
2a3,413
>   "version": "go1.27rc1",
>   "stable": false,
>   "files": [
>    {
>     "filename": "go1.27rc1.src.tar.gz",
>     "os": "",
>     "arch": "",
>     "version": "go1.27rc1",
>     "sha256": "338f51f557c6db1235a3eeb89a0936af6f4e0d4116291ef3b8e41186bc655334",
>     "size": 35025205,
>     "kind": "source"
>    },
>    {
>     "filename": "go1.27rc1.aix-ppc64.tar.gz",
>     "os": "aix",
>     "arch": "ppc64",
>     "version": "go1.27rc1",
>     "sha256": "f6a96fce2f6b02600fc20f9095ac5f6d4073ebcf566b423c3532d53f6164be4b",
>     "size": 68895855,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.darwin-amd64.tar.gz",
>     "os": "darwin",
>     "arch": "amd64",
>     "version": "go1.27rc1",
>     "sha256": "ec2abfa675a1882a13fd72035bdc50635b5b4a2b424c1f692a5737b0a333a322",
>     "size": 71647298,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.darwin-amd64.pkg",
>     "os": "darwin",
>     "arch": "amd64",
>     "version": "go1.27rc1",
>     "sha256": "93a832f08f7f7f51527b345030e04581768af22c3b5659addd8c4b938c7f749a",
>     "size": 73000406,
>     "kind": "installer"
>    },
>    {
>     "filename": "go1.27rc1.darwin-arm64.tar.gz",
>     "os": "darwin",
>     "arch": "arm64",
>     "version": "go1.27rc1",
>     "sha256": "7b7b4d66fc0a7bc8e57b3602340dfef46d4f5f95fc5d30e5c5af6a671830de54",
>     "size": 68247319,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.darwin-arm64.pkg",
>     "os": "darwin",
>     "arch": "arm64",
>     "version": "go1.27rc1",
>     "sha256": "29e67c2634426188e5c7b218a419a7721d3f20a62db2a1b446bcea650458dcca",
>     "size": 69355105,
>     "kind": "installer"
>    },
>    {
>     "filename": "go1.27rc1.dragonfly-amd64.tar.gz",
>     "os": "dragonfly",
>     "arch": "amd64",
>     "version": "go1.27rc1",
>     "sha256": "00b116990e93afc754964c2c64ce81960d6c6a12f60c0c4a9695c97a7b44919a",
>     "size": 70069831,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.freebsd-386.tar.gz",
>     "os": "freebsd",
>     "arch": "386",
>     "version": "go1.27rc1",
>     "sha256": "40c742c86b69d1cd3d5efe0e4ad750e21eedbbc4d10796903e1d9598148b5e76",
>     "size": 68240407,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.freebsd-amd64.tar.gz",
>     "os": "freebsd",
>     "arch": "amd64",
>     "version": "go1.27rc1",
>     "sha256": "b2e5777faf4ecf4d9398601b3d9c4c5d99b5b11b90e1481f57350e6c6d2ad746",
>     "size": 70163502,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.freebsd-arm.tar.gz",
>     "os": "freebsd",
>     "arch": "arm",
>     "version": "go1.27rc1",
>     "sha256": "8a0ea02fba1de09ab3e58129785782cae9991cb6e9a4fecc78672972c5c8f54c",
>     "size": 68271809,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.freebsd-arm64.tar.gz",
>     "os": "freebsd",
>     "arch": "arm64",
>     "version": "go1.27rc1",
>     "sha256": "9034182a906e7fd8cc3f8753c238e2d881cece026949434fce00343a3748422e",
>     "size": 66628937,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.illumos-amd64.tar.gz",
>     "os": "illumos",
>     "arch": "amd64",
>     "version": "go1.27rc1",
>     "sha256": "ac5f21a9c6b88406fbadcb38f6dad05d2a57b066298ca8c20f282eced24767a6",
>     "size": 69967152,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-386.tar.gz",
>     "os": "linux",
>     "arch": "386",
>     "version": "go1.27rc1",
>     "sha256": "31ad63237149d518cc79dcc7b6c753308f1233610793070d2f794a3e82d6520b",
>     "size": 68604354,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-amd64.tar.gz",
>     "os": "linux",
>     "arch": "amd64",
>     "version": "go1.27rc1",
>     "sha256": "102a6055d682b1f233bc1741122cc6fddae7a7dded1305fbcc30079984187144",
>     "size": 70485396,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-arm64.tar.gz",
>     "os": "linux",
>     "arch": "arm64",
>     "version": "go1.27rc1",
>     "sha256": "e9338b657430c7c32fffec696ce7d7b0286f99b65f8f90a2f5a6781a34f34928",
>     "size": 66941862,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-armv6l.tar.gz",
>     "os": "linux",
>     "arch": "armv6l",
>     "version": "go1.27rc1",
>     "sha256": "7691242aea8fa8f46ce0db07047d6943b75e79429ac8792b630e5871ba6447ea",
>     "size": 68845706,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-loong64.tar.gz",
>     "os": "linux",
>     "arch": "loong64",
>     "version": "go1.27rc1",
>     "sha256": "fc7723ecba59efc2e92e7d95ca0a9db454cd3170fec594ce2a00c06476c89336",
>     "size": 68464785,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-mips.tar.gz",
>     "os": "linux",
>     "arch": "mips",
>     "version": "go1.27rc1",
>     "sha256": "04bf247e29fe80debe9cfd6d853fa21a02e0544163877b80a722cf3802f4c233",
>     "size": 66485140,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-mips64.tar.gz",
>     "os": "linux",
>     "arch": "mips64",
>     "version": "go1.27rc1",
>     "sha256": "832fb8e4702d01bd0e1905fc32052585595a6df512e4d2fc1d7508d6011d4bfc",
>     "size": 66148088,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-mips64le.tar.gz",
>     "os": "linux",
>     "arch": "mips64le",
>     "version": "go1.27rc1",
>     "sha256": "4bcc74f97900096eed54e072f99a9521bcef17131cd1e811ae090a7381c0b890",
>     "size": 65816923,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-mipsle.tar.gz",
>     "os": "linux",
>     "arch": "mipsle",
>     "version": "go1.27rc1",
>     "sha256": "3bcf69bb7af018018d7d2fc5a019df9fc6f2e1d0805588408930cf103ffeb48b",
>     "size": 66250438,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-ppc64.tar.gz",
>     "os": "linux",
>     "arch": "ppc64",
>     "version": "go1.27rc1",
>     "sha256": "11c1b938bb07ec014c0173970449402cec650feaf8f67920f35ba4ccecf514cb",
>     "size": 67784376,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-ppc64le.tar.gz",
>     "os": "linux",
>     "arch": "ppc64le",
>     "version": "go1.27rc1",
>     "sha256": "0cef21c91dc811b0f0897cdb80eca5b917d24591c66e25fe2ad8b9a335d34cdd",
>     "size": 67709982,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-riscv64.tar.gz",
>     "os": "linux",
>     "arch": "riscv64",
>     "version": "go1.27rc1",
>     "sha256": "63175d67d21565cfc82de0b05f775b4309c588ae90e8231b6549d6e21399714b",
>     "size": 68498478,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.linux-s390x.tar.gz",
>     "os": "linux",
>     "arch": "s390x",
>     "version": "go1.27rc1",
>     "sha256": "b15989b9c6926641d7f45e0c7785099a85ada1713842c5a0653d8f83c1cdba34",
>     "size": 69491171,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.netbsd-386.tar.gz",
>     "os": "netbsd",
>     "arch": "386",
>     "version": "go1.27rc1",
>     "sha256": "ca66e1f14aeb2b49840bd81c86441b378134ebef05d7ffa3e22e40cd2f84598e",
>     "size": 68172724,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.netbsd-amd64.tar.gz",
>     "os": "netbsd",
>     "arch": "amd64",
>     "version": "go1.27rc1",
>     "sha256": "3f08855ede5e432e5d3d130aaf8c928a1054ee712b750fc53491bc68ac0fa791",
>     "size": 70074651,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.netbsd-arm.tar.gz",
>     "os": "netbsd",
>     "arch": "arm",
>     "version": "go1.27rc1",
>     "sha256": "ef4f1ae9d713f5dac5a313abcc8dbd6e3ff58436dc7194c204b6ecc3fa26bba4",
>     "size": 68204971,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.netbsd-arm64.tar.gz",
>     "os": "netbsd",
>     "arch": "arm64",
>     "version": "go1.27rc1",
>     "sha256": "6f0b7ab2ea44a901317309a2ad9207e0342cc0b896589419468f5df5fcf11c33",
>     "size": 66573883,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.openbsd-386.tar.gz",
>     "os": "openbsd",
>     "arch": "386",
>     "version": "go1.27rc1",
>     "sha256": "15329584e26b91bd101fd0016ce12ec134fdeab6552e9a7bb730a078db28f75f",
>     "size": 67962883,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.openbsd-amd64.tar.gz",
>     "os": "openbsd",
>     "arch": "amd64",
>     "version": "go1.27rc1",
>     "sha256": "bd2b3bec3f0b03ccb29510b85dfae243e24d36acd0e2edc27d6132df36368d1a",
>     "size": 69888923,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.openbsd-arm.tar.gz",
>     "os": "openbsd",
>     "arch": "arm",
>     "version": "go1.27rc1",
>     "sha256": "68d67ef70036bd3917a118591e8a65e6e3b24c58a35e179a63079d7bcc6f8b3b",
>     "size": 68013196,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.openbsd-arm64.tar.gz",
>     "os": "openbsd",
>     "arch": "arm64",
>     "version": "go1.27rc1",
>     "sha256": "364a46df867ca422938a26de0c2aef838c5cb1741b6e488b9cbe4f07c3ae5427",
>     "size": 66398498,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.openbsd-ppc64.tar.gz",
>     "os": "openbsd",
>     "arch": "ppc64",
>     "version": "go1.27rc1",
>     "sha256": "9bfc84482dae5861c3376e64409c04edbd2deb5dcc8a7831231b0f058713e002",
>     "size": 67133464,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.openbsd-riscv64.tar.gz",
>     "os": "openbsd",
>     "arch": "riscv64",
>     "version": "go1.27rc1",
>     "sha256": "54ce2606a43cdf3b305aa595cb65cee3acfd597b2a6d687c39d3f7a00e4eb0f7",
>     "size": 67970725,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.plan9-386.tar.gz",
>     "os": "plan9",
>     "arch": "386",
>     "version": "go1.27rc1",
>     "sha256": "60eb3561dc4d4c2239c582205216a1112cc59cb3acfaf7d9c6263db7aea9d57b",
>     "size": 66960603,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.plan9-amd64.tar.gz",
>     "os": "plan9",
>     "arch": "amd64",
>     "version": "go1.27rc1",
>     "sha256": "052dae464eadc7270c32cec2834944e736f0aba560c8cacdcdd6ef4a3f62cadb",
>     "size": 68909430,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.plan9-arm.tar.gz",
>     "os": "plan9",
>     "arch": "arm",
>     "version": "go1.27rc1",
>     "sha256": "d07d3bd6581cbae3bdaa5c677bc3dcae85a0af0e9c7952274b6a5d37bad2f6c7",
>     "size": 67008585,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.solaris-amd64.tar.gz",
>     "os": "solaris",
>     "arch": "amd64",
>     "version": "go1.27rc1",
>     "sha256": "38092bc6f6fa8a5dee82c7f2274f9b6c636959fe828746608f4279c1cc405d25",
>     "size": 69972926,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.windows-386.zip",
>     "os": "windows",
>     "arch": "386",
>     "version": "go1.27rc1",
>     "sha256": "2f6053b3fc2695ce956c371cb29d9d0dc72435596bfe3f9134d6c709b8f5f7af",
>     "size": 77565248,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.windows-386.msi",
>     "os": "windows",
>     "arch": "386",
>     "version": "go1.27rc1",
>     "sha256": "4acd318a2a4807851f22b2c4a1b1c544604f3507a75598dc02e8ec5081f4a1e8",
>     "size": 64516096,
>     "kind": "installer"
>    },
>    {
>     "filename": "go1.27rc1.windows-amd64.zip",
>     "os": "windows",
>     "arch": "amd64",
>     "version": "go1.27rc1",
>     "sha256": "10d2c755c76ca94008558bb9ec93154529ea1c0a38abe938d9b6406a9d18ffe3",
>     "size": 78870344,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.windows-amd64.msi",
>     "os": "windows",
>     "arch": "amd64",
>     "version": "go1.27rc1",
>     "sha256": "391dacca87969b96ca73a5ffd57a1cb01cc609f52c767db0bd964255a7dea3ce",
>     "size": 66011136,
>     "kind": "installer"
>    },
>    {
>     "filename": "go1.27rc1.windows-arm64.zip",
>     "os": "windows",
>     "arch": "arm64",
>     "version": "go1.27rc1",
>     "sha256": "3e08bcba6a65615bb69f8e9a38a7883445184807f68c877cb35119b2c6dbcfec",
>     "size": 74970814,
>     "kind": "archive"
>    },
>    {
>     "filename": "go1.27rc1.windows-arm64.msi",
>     "os": "windows",
>     "arch": "arm64",
>     "version": "go1.27rc1",
>     "sha256": "bd9333eb6b9a31efd8c5625240127066e276e939e99dc3e1d960aa37513da7d5",
>     "size": 63479808,
>     "kind": "installer"
>    }
>   ]
>  },
>  {

```
