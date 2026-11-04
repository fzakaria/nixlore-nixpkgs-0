From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pwvucontrol
Date: Wed, 04 Nov 2026 10:08:35 +0000
Message-ID: <583018.c6628099621@nixpkgs.nixlore.dev>
In-Reply-To: <583018@nixpkgs.nixlore.dev>
References: <583018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583018#issuecomment-6628099621
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is because upstream force-pushed to update the `Cargo.lock` file and the `meson.build` file and keep version 0.5.3; so the hash of the FOD has a mismatch when trying to build locally by fetching yourself.

[Hydra](https://hydra.nixos.org/build/351593359/step/1/log) has the "original" 0.5.3 source (/nix/store/yyjbry014384qp284ci9k0cc7z62q9f5-source).

Checkout of a Git clone of [0.5.3 of `pwvucontrol`](https://github.com/saivert/pwvucontrol/releases/tag/0.5.3) and the resulting diff.

diff -r meson.build /nix/store/yyjbry014384qp284ci9k0cc7z62q9f5-source/meson.build
``` diff
<           version: '0.5.3',
---
>           version: '0.5.2',
```
diff -r Cargo.lock /nix/store/yyjbry014384qp284ci9k0cc7z62q9f5-source/Cargo.lock
``` diff
< version = "1.0.103"
---
> version = "1.0.102"
34c34
< checksum = "2a4385e2e34eb35d6b3efe798b9eb88096925d87726c0798709bf56d9ed84af3"
---
> checksum = "7f202df86484c868dbad7eaa557ef785d5c66295e41b460ef922eca0723b842c"
38c38
< version = "1.5.1"
---
> version = "1.5.0"
40c40
< checksum = "f2032f911046de80f0a198e0901378627c33f59ea0ac00e363d481118bd70a53"
---
> checksum = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954eaa885384a6165172e7e8"
57c57
<  "shlex 1.3.0",
---
>  "shlex",
63c63
< version = "2.13.0"
---
> version = "2.11.1"
65c65
< checksum = "b4388bee8683e3d04af747c73422af53102d2bd24d9eadb6cbc100baef4b43f8"
---
> checksum = "c4512299f36f043ab09a583e57bceb5a5aab7a73db1805848e8fef3c9e8c78b3"
104c104
< version = "1.2.66"
---
> version = "1.2.61"
106c106
< checksum = "f5d6cac793997bd970000024b2934968efe83b382de4fdcf4fcb46b6ee4ad996"
---
> checksum = "d16d90359e986641506914ba71350897565610e87ce0ad9e6f28569db3dd5c6d"
109c109
<  "shlex 2.0.1",
---
>  "shlex",
133c133
< version = "0.20.8"
---
> version = "0.20.7"
135c135
< checksum = "fb693542bcafa528e198be0ebd9d3632ca5b7c93dbe7237460e199910835997c"
---
> checksum = "3c6b04e07d8080154ed4ac03546d9a2b303cc2fe1901ba0b35b301516e289368"
138c138
<  "target-lexicon 0.13.5",
---
>  "target-lexicon 0.13.3",
181c181
< version = "1.16.0"
---
> version = "1.15.0"
183c183
< checksum = "91622ff5e7162018101f2fea40d6ebf4a78bbe5a49736a2020649edf9693679e"
---
> checksum = "48c757948c5ede0e46177b7add2e67155f70e33c07fea8284df6576da70b3719"
578c578
< version = "0.17.1"
---
> version = "0.17.0"
580c580
< checksum = "ed5909b6e89a2db4456e54cd5f673791d7eca6732202bbf2a9cc504fe2f9b84a"
---
> checksum = "4f467dd6dccf739c208452f8014c75c18bb8301b050ad1cfb27153803edb0f51"
725c725
< version = "0.4.33"
---
> version = "0.4.29"
727c727
< checksum = "0ceec5bc11778974d1bcb055b18002eba7f4b3518b6a0081b3af5f21666da9ad"
---
> checksum = "5e5032e24019045c762d3c0f28f5b6b8bbf38563a65908389bf7978758920897"
740c740
< version = "2.8.3"
---
> version = "2.8.0"
742c742
< checksum = "cf8baf1c55e62ffcace7a9f06f4bd9cd3f0c4beb022d3b367256b91b87513d98"
---
> checksum = "f8ca58f447f06ed17d5fc4043ce1b10dd205e060fb3ce5b979b8ed8e59ff3f79"
895c895
<  "toml_edit 0.25.12+spec-1.1.0",
---
>  "toml_edit 0.25.11+spec-1.1.0",
926c926
< version = "1.0.46"
---
> version = "1.0.45"
928c928
< checksum = "dfbc457d0c7a0759a614551b11a6409e5951f6c7537be1f1b7682b9ae9230368"
---
> checksum = "41f2619966050689382d2b44f664f4bc593e129785a36d6ee376ddf37259b924"
950c950
< version = "1.12.4"
---
> version = "1.12.3"
952c952
< checksum = "f1292b7759ae1cb9ec195452d1390a074f0cd8541ab7a5a8c31cd6db45d4a6ba"
---
> checksum = "e10754a14b9137dd7b1e3e5b0493cc9171fdd105e0ab477f51b72e7f3ac0e276"
973c973
< version = "0.8.11"
---
> version = "0.8.10"
975c975
< checksum = "d6f6ff9a378485b298a5286656da665ba74413d36db0979633275d2e708145d4"
---
> checksum = "dc897dd8d9e8bd1ed8cdad82b5966c3e0ecae09fb1907d58efaa013543185d0a"
979c979
< version = "2.1.3"
---
> version = "2.1.2"
981c981
< checksum = "6b1e7f9a428571be2dc5bc0505c13fb6bf936822b894ec87abf8a08a4e51742d"
---
> checksum = "94300abf3f1ae2e2b8ffb7b58043de3d399c73fa6f4b73826402a5c457614dbe"
1052,1057d1051
< name = "shlex"
< version = "2.0.1"
< source = "registry+https://github.com/rust-lang/crates.io-index"
< checksum = "f8fadd59c855ef2080decdef8ff161eb6661b86933c9d82e5ba29dc602a55aba"
<
< [[package]]
1065c1059
< version = "1.15.2"
---
> version = "1.15.1"
1067c1061
< checksum = "8ed6a63f02c8539c91a8685a86f4099661ba3da017932f6ebbea6de3f0fa7c90"
---
> checksum = "67b1b7a3b5fe4f1376887184045fcf45c69e92af734b7aaddc05fb777b6fbd03"
1071c1065
< version = "2.0.118"
---
> version = "2.0.117"
1073c1067
< checksum = "1b9ae57f904213ebb649ce6895b8a66c66f0203b9319718f69a5612a065b1422"
---
> checksum = "e665b8803e7b1d2a727f4023456bbbbe74da67099c585258af0ad9c5013b9b99"
1099c1093
<  "cfg-expr 0.20.8",
---
>  "cfg-expr 0.20.7",
1114c1108
< version = "0.13.5"
---
> version = "0.13.3"
1116c1110
< checksum = "adb6935a6f5c20170eeceb1a3835a49e12e19d792f6dd344ccc76a985ca5a6ca"
---
> checksum = "df7f62577c25e07834649fc3b39fafdc597c0a3527dc1c60129201ccfcbaa50c"
1168c1162
<  "winnow 1.0.3",
---
>  "winnow 1.0.2",
1204c1198
< version = "0.25.12+spec-1.1.0"
---
> version = "0.25.11+spec-1.1.0"
1206c1200
< checksum = "d2153edc6955a6c354fad8f5efd38b6a8769bdccf9fe50f8e1329f81b0baa5d7"
---
> checksum = "0b59c4d22ed448339746c59b905d24568fcbb3ab65a500494f7b8c3e97739f2b"
1211c1205
<  "winnow 1.0.3",
---
>  "winnow 1.0.2",
1220c1214
<  "winnow 1.0.3",
---
>  "winnow 1.0.2",
1237c1231
< version = "1.13.3"
---
> version = "1.13.2"
1239c1233
< checksum = "c6f5d3c3b1bf09027a88a6bc961fc00497d651009560b5463668dc81b0fa87a8"
---
> checksum = "9629274872b2bfaf8d66f5f15725007f635594914870f65218920345aa11aa8c"
1307c1301
< version = "1.0.3"
---
> version = "1.0.2"
1309c1303
< checksum = "0592e1c9d151f854e6fd382574c3a0855250e1d9b2f99d9281c6e6391af352f1"
---
> checksum = "2ee1708bef14716a11bae175f579062d4554d95be2c6829f518df847b7b3fdd0"
```
