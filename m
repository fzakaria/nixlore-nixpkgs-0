From: "JoePricey" <JoePricey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nextcloud34 & package updates
Date: Mon, 29 Jun 2026 18:40:45 +0000
Message-ID: <536719.c4835816739@nixpkgs.nixlore.dev>
In-Reply-To: <536719@nixpkgs.nixlore.dev>
References: <536719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536719#issuecomment-4835816739
X-GitHub-Login: JoePricey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why recognize 12 doesn't work: https://github.com/PriceChild/nixpkgs/commit/41fa3acda7f5cb233432a2dc52020650242e2212
```
$ nix build .........
<snip>
error: Cannot build '/nix/store/p4d0bj6prydrvdsp8hk8a2f6l16p8ihw-nextcloud-app-recognize-12.0.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/qb4n2i9kay6226zlr1sqswhfsbv0fm9n-nextcloud-app-recognize-12.0.0
       Last 2 log lines:
       > Running phase: unpackPhase
       > Running phase: patchPhase
       For full logs, run:
         nix log /nix/store/p4d0bj6prydrvdsp8hk8a2f6l16p8ihw-nextcloud-app-recognize-12.0.0.drv
<snip>
$ nix log /nix/store/p4d0bj6prydrvdsp8hk8a2f6l16p8ihw-nextcloud-app-recognize-12.0.0.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
$ cat /nix/store/p4d0bj6prydrvdsp8hk8a2f6l16p8ihw-nextcloud-app-recognize-12.0.0.drv
Derive([("out","/nix/store/qb4n2i9kay6226zlr1sqswhfsbv0fm9n-nextcloud-app-recognize-12.0.0","","")],[("/nix/store/3msr9f15pdsapgph1q8wvjqf15kcmr61-node-pre-gyp-2.0.1.drv",["out"]),("/nix/store/64nhwh6dxyhxnr0np9nkwn8ccrrqc2hk-libtensorflow-cpu-linux-x86_64-2.9.1.tar.gz.drv",["out"]),("/nix/store/czlviz2byqmb61l63afd2hwyhz1935f8-recognize-12.0.0.tar.gz.drv",["out"]),("/nix/store/d8rrzn9gg475brqyfpdaa3w76gzwmvx4-python3-3.13.13.drv",["out"]),("/nix/store/g7p7rs03xah2w00a142hzas9h4fkwpck-bash-5.3p9.drv",["out"]),("/nix/store/hv1r15ir3ydshaprqq75lilzcyhz45hv-node-gyp-13.0.0.drv",["out"]),("/nix/store/hwfi98yarrbhlncwsgad2bjw2g2ighqh-nodejs-22.23.1.drv",["out"]),("/nix/store/l0x59a9gpwqh6rxxx2sxbl5nd72r4bc8-stdenv-linux.drv",["out"]),("/nix/store/sd13qqm7hk5w16j1791xym4f6dhkpdpb-util-linux-2.42.drv",["bin","dev"]),("/nix/store/x2gdlljws9rb3bq6im341yq7lb8c7x8w-ffmpeg-headless-8.1.1.drv",["bin"]),("/nix/store/z5q3g4xx9myhpixs8h1wnzm8garmbm47-v12.0.0.tar.gz.drv",["out"])],["/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh","/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"],"x86_64-linux","/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/bash",["-e","/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh","/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"],[("__structuredAttrs",""),("buildInputs",""),("buildPhase","runHook preBuild\n\ncd recognize\n\n# Install tfjs dependency\nexport CPPFLAGS=\"-I/nix/store/znxrv89969njb8fxyyn8rz4ygmmcjpw9-nodejs-22.23.1/include/node -Ideps/include\"\ncd node_modules/@tensorflow/tfjs-node\nnode-pre-gyp install --prefer-offline --build-from-source --nodedir=/nix/store/znxrv89969njb8fxyyn8rz4ygmmcjpw9-nodejs-22.23.1\nrm -r ./build-tmp-napi-v*/\ncd -\n\n# Test tfjs returns exit code 0\nnode src/test_libtensorflow.js\ncd ..\n\nrunHook postBuild\n"),("builder","/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/bash"),("cmakeFlags",""),("configureFlags",""),("depsBuildBuild",""),("depsBuildBuildPropagated",""),("depsBuildTarget",""),("depsBuildTargetPropagated",""),("depsHostHost",""),("depsHostHostPropagated",""),("depsTargetTarget",""),("depsTargetTargetPropagated",""),("doCheck",""),("doInstallCheck",""),("installPhase","runHook preInstall\n\napproot=\"$(dirname $(dirname $(find -path '*/appinfo/info.xml' | head -n 1)))\"\nif [ -d \"$approot\" ]; then\n  mv \"$approot/\" $out\n  chmod -R a-w $out\nfi\n\nrunHook postInstall\n"),("mesonFlags",""),("name","nextcloud-app-recognize-12.0.0"),("nativeBuildInputs","/nix/store/znxrv89969njb8fxyyn8rz4ygmmcjpw9-nodejs-22.23.1 /nix/store/glhi8zvaa22d3ghl0gzl3z1qvjk23sr3-node-pre-gyp-2.0.1 /nix/store/g2a3pjaq93a32yji3i5wpwvdf7rzhisd-node-gyp-13.0.0 /nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13 /nix/store/krdknpfx2cz2jxg1xp223zyy8h2l7laq-util-linux-2.42-dev"),("out","/nix/store/qb4n2i9kay6226zlr1sqswhfsbv0fm9n-nextcloud-app-recognize-12.0.0"),("outputs","out"),("patches",""),("pname","nextcloud-app-recognize"),("postPatch","# Make it clear we are not reading the node in settings\nsed -i \"/'node_binary'/s:'\"\"':'Nix Controlled':\" recognize/lib/Service/SettingsService.php\n\n# Replace all occurrences of node (and check that we actually removed them all)\ntest \"$(grep \"get[a-zA-Z]*('node_binary'\" recognize/lib/**/*.php | wc -l)\" -gt 0\nsubstituteInPlace recognize/lib/**/*.php \\\n  --replace-quiet \"\\$this->settingsService->getSetting('node_binary')\" \"'/nix/store/znxrv89969njb8fxyyn8rz4ygmmcjpw9-nodejs-22.23.1/bin/node'\" \\\n  --replace-quiet \"\\$this->config->getAppValueString('node_binary', '\"\"')\" \"'/nix/store/znxrv89969njb8fxyyn8rz4ygmmcjpw9-nodejs-22.23.1/bin/node'\" \\\n  --replace-quiet \"\\$this->config->getAppValueString('node_binary')\" \"'/nix/store/znxrv89969njb8fxyyn8rz4ygmmcjpw9-nodejs-22.23.1/bin/node'\"\ntest \"$(grep \"get[a-zA-Z]*('node_binary'\" recognize/lib/**/*.php | wc -l)\" -eq 0\n\n# Skip trying to install it... (less warnings in the log)\nsed  -i '/public function run/areturn ; //skip' recognize/lib/Migration/InstallDeps.php\n\nln -s /nix/store/8s3h27dpxqqbvb6by2v5c3lfj7vs8v8y-ffmpeg-headless-8.1.1-bin/bin/ffmpeg recognize/node_modules/ffmpeg-static/ffmpeg\n\nsubstituteInPlace recognize/lib/Classifiers/Classifier.php \\\n  --replace-fail \\\n    'taskset' \\\n    '/nix/store/qjs15klpvpwz64pjdspy3mln6d54pd8f-util-linux-2.42-bin/bin/taskset'\n"),("propagatedBuildInputs",""),("propagatedNativeBuildInputs",""),("srcs","/nix/store/g71khn2h3jlzvyl5k66sz85gqwirgf09-recognize-12.0.0.tar.gz /nix/store/2jxwn1l658yfhy8z5scszfk41mr8pbzr-v12.0.0.tar.gz /nix/store/4mcaqm4qnk9pv32gzgvsmpdx55naa8nz-libtensorflow-cpu-linux-x86_64-2.9.1.tar.gz"),("stdenv","/nix/store/xknwpg5yjxxsffmwdmpys269543wpdy5-stdenv-linux"),("strictDeps",""),("system","x86_64-linux"),("unpackPhase","# Merge the app and the models from github\ntar -xzpf \"/nix/store/g71khn2h3jlzvyl5k66sz85gqwirgf09-recognize-12.0.0.tar.gz\" recognize\ntar -xzpf \"/nix/store/2jxwn1l658yfhy8z5scszfk41mr8pbzr-v12.0.0.tar.gz\" -C recognize --strip-components=1 recognize-12.0.0/models\n# Place the tensorflow lib at the right place for building\ntar -xzpf \"/nix/store/4mcaqm4qnk9pv32gzgvsmpdx55naa8nz-libtensorflow-cpu-linux-x86_64-2.9.1.tar.gz\" -C recognize/node_modules/@tensorflow/tfjs-node/deps\n"),("version","12.0.0")])
```
