From: "GIP2000" <GIP2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 12:00:21 +0000
Message-ID: <558890.c5509181226@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#issuecomment-5509181226
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change seems to break nearly half of existing typescript packages. Until that is resolved, changing pname does not seem worth the trouble.
>
> We are seeing similar errors with the update to typescript 6.x as well.
>
> https://github.com/NixOS/nixpkgs/pull/503215
>
> I have not split a language toolchain into multiple versions in nixpkgs myself, but separating them into typescript_5_9, typescript_6_0, and typescript_7_0 would be easier to handle.
> Keeping multiple versions is generally discouraged, but looking at esbuild, not having multiple versions has caused dependent packages to define their own esbuild versions. To avoid that situation, splitting typescript version seems reasonable.
>
> Today, after this PR, the typescript-go repository was officially archived.
> Updating the `source` and `updateScript` for typescript-go is urgently needed without waiting for this PR to merge, so I will open a PR for it.
>
> ---
>
>
> ## `nixpkgs-review` result
>
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
>
> Command: `nixpkgs-review pr 558890`
> Commit: `7e145be2f0c37e7e8ba6588c8cd7f647a3dd0331`
>
> ---
> ### `x86_64-linux`
>
>   :x: 14 packages failed to build:
>
>
- ags_1
>
- convertx
>
- decibels
>
- github-desktop
>
- gnome-weather
>
- imgbrd-grabber
>
- kdePackages.karousel
>
- mcp-server-filesystem
>
- mcp-server-memory
>
- mcp-server-sequential-thinking
>
- opcua-commander
>
- vscode-css-languageserver
>
- vscode-json-languageserver
>
- weylus
>
>
>
>   :white_check_mark: 18 packages built:
>
>
- adw-bluetooth
>
- angular-language-server
>
- authentik
>
- autobrr
>
- element-desktop
>
- gnomeExtensions.pop-shell
>
- haskellPackages.aeson-typescript
>
- haskellPackages.servant-typescript
>
- ignition
>
- ironcalc
>
- mediaharbor
>
- mqtt-explorer
>
- qui
>
- spectral-language-server
>
- surrealist
>
- typescript
>
- typescript-language-server
>
- ycmd
>
>
>
>
> ---
>
> Error logs: `x86_64-linux`
>
> ags_1
> <pre>build flags: -j4
> [1/22] Generating src/typescript-compile with a custom command
> FAILED: [code=2] src/tsc-output
> /nix/store/m4dmnn7jpa3qqnzrq491yj10ad58xviy-typescript-7.0.2/bin/tsc --outDir /build/source/build/tsc-out
> ../tsconfig.json(10,9): error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./src&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>   Visit https://aka.ms/ts6 for migration information.
> ../tsconfig.json(12,29): error TS5108: Option &#x27;moduleResolution=node10&#x27; has been removed. Please remove it from your configuration.
> ../tsconfig.json(13,9): error TS5102: Option &#x27;baseUrl&#x27; has been removed. Please remove it from your configuration.
>   Use &#x27;&quot;paths&quot;: {&quot;*&quot;: [&quot;./*&quot;]}&#x27; instead.
> [2/22] Generating GObject enum file subprojects/gvc/gvc-enum-types.c (wrapped by meson because command contains newlines, to capture output)
> [3/22] Generating GObject enum file subprojects/gvc/gvc-enum-types.h (wrapped by meson because command contains newlines, to capture output)
> [4/22] Compiling C object subprojects/gutils/libgutils.so.p/pam.c.o
> ../subprojects/gutils/pam.c: In function &#x27;auth_thread&#x27;:
> ../subprojects/gutils/pam.c:50:34: warning: unused parameter &#x27;object&#x27; [-Wunused-parameter]
>    50 |                   gpointer       object,
>       |                   ~~~~~~~~~~~~~~~^~~~~~
> ../subprojects/gutils/pam.c:52:34: warning: unused parameter &#x27;cancellable&#x27; [-Wunused-parameter]
>    52 |                   GCancellable  *cancellable) {
>       |                   ~~~~~~~~~~~~~~~^~~~~~~~~~~
> ninja: build stopped: subcommand failed.</pre>
>
>
> convertx
> <pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
> unpacking source archive /nix/store/530rjhvk8n4vpchm9xjbxx43avxm7plj-source
> source root is source
> Running phase: patchPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
> Running phase: buildPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
> ≈ tailwindcss v4.3.3
>
> Done in 828ms
> tsconfig.json:13:5 - error TS5102: Option &#x27;downlevelIteration&#x27; has been removed. Please remove it from your configuration.
>
> 13     &quot;downlevelIteration&quot;: true,
>        ~~~~~~~~~~~~~~~~~~~~
>
>
> Found 1 error in tsconfig.json:13
> </pre>
>
>
> decibels
> <pre>[46/60] Building translation po/sk/LC_MESSAGES/org.gnome.Decibels-sk.mo
> [47/60] Building translation po/sr@latin/LC_MESSAGES/org.gnome.Decibels-sr@latin.mo
> [48/60] Building translation po/sr/LC_MESSAGES/org.gnome.Decibels-sr.mo
> [49/60] Building translation po/sv/LC_MESSAGES/org.gnome.Decibels-sv.mo
> [50/60] Building translation po/th/LC_MESSAGES/org.gnome.Decibels-th.mo
> [51/60] Generating src/typescript-compile with a custom command
> FAILED: [code=2] src/application.js src/drag-overlay.js src/empty.js src/error.js src/header.js src/main.js src/mpris.js src/playback-rate-button.js src/player.js src/stream.js src/volume-button.js src/waveform-bar-chart.js src/waveform-generator.js src/waveform-scale.js src/window.js
> /nix/store/m4dmnn7jpa3qqnzrq491yj10ad58xviy-typescript-7.0.2/bin/tsc --project ../tsconfig.json --outDir src
> ../tsconfig.json(10,5): error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./src&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>   Visit https://aka.ms/ts6 for migration information.
> ../tsconfig.json(12,25): error TS5108: Option &#x27;moduleResolution=node10&#x27; has been removed. Please remove it from your configuration.
> ../tsconfig.json(13,5): error TS5102: Option &#x27;baseUrl&#x27; has been removed. Please remove it from your configuration.
>   Use &#x27;&quot;paths&quot;: {&quot;*&quot;: [&quot;./*&quot;]}&#x27; instead.
> ../tsconfig.json(16,9): error TS5090: Non-relative paths are not allowed. Did you forget a leading &#x27;./&#x27;?
> ../tsconfig.json(17,9): error TS5090: Non-relative paths are not allowed. Did you forget a leading &#x27;./&#x27;?
> ../tsconfig.json(18,9): error TS5090: Non-relative paths are not allowed. Did you forget a leading &#x27;./&#x27;?
> [52/60] Building translation po/ug/LC_MESSAGES/org.gnome.Decibels-ug.mo
> [53/60] Building translation po/tr/LC_MESSAGES/org.gnome.Decibels-tr.mo
> [54/60] Generating data/blueprints with a custom command
> ninja: build stopped: subcommand failed.</pre>
>
>
> github-desktop
> <pre>  SOLINK_MODULE(target) Release/obj.target/desktop-notifications.node
>   COPY Release/desktop-notifications.node
> make: Leaving directory &#x27;/build/source/app/node_modules/desktop-notifications/build&#x27;
> gyp info ok
> tsconfig.json:4:25 - error TS5108: Option &#x27;moduleResolution=node10&#x27; has been removed. Please remove it from your configuration.
>
> 4     &quot;moduleResolution&quot;: &quot;node&quot;,
>                           ~~~~~~
>
> tsconfig.json:16:5 - error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./lib&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>   Visit https://aka.ms/ts6 for migration information.
>
> 16     &quot;outDir&quot;: &quot;./dist&quot;,
>        ~~~~~~~~
>
>
> Found 2 errors in the same file, starting at: tsconfig.json:4
>
> error Command failed with exit code 2.
> info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
>
>
> gnome-weather
> <pre>[77/91] Building translation po/ta/LC_MESSAGES/org.gnome.Weather-ta.mo
> [78/91] Building translation po/te/LC_MESSAGES/org.gnome.Weather-te.mo
> [79/91] Building translation po/tg/LC_MESSAGES/org.gnome.Weather-tg.mo
> [80/91] Building translation po/th/LC_MESSAGES/org.gnome.Weather-th.mo
> [81/91] Building translation po/ug/LC_MESSAGES/org.gnome.Weather-ug.mo
> [82/91] Building translation po/tr/LC_MESSAGES/org.gnome.Weather-tr.mo
> [83/91] Building translation po/uk/LC_MESSAGES/org.gnome.Weather-uk.mo
> [84/91] Building translation po/uz/LC_MESSAGES/org.gnome.Weather-uz.mo
> [85/91] Building translation po/zh_CN/LC_MESSAGES/org.gnome.Weather-zh_CN.mo
> [86/91] Building translation po/zh_HK/LC_MESSAGES/org.gnome.Weather-zh_HK.mo
> [87/91] Building translation po/zh_TW/LC_MESSAGES/org.gnome.Weather-zh_TW.mo
> [88/91] Building translation po/vi/LC_MESSAGES/org.gnome.Weather-vi.mo
> [89/91] Generating src/typescript-compile with a custom command
> FAILED: [code=2] src/tsc-output
> /nix/store/m4dmnn7jpa3qqnzrq491yj10ad58xviy-typescript-7.0.2/bin/tsc --project ../tsconfig.json --outDir /build/gnome-weather-50.0/build/tsc-out
> ../tsconfig.json(2,5): error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./src&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>   Visit https://aka.ms/ts6 for migration information.
> ../tsconfig.json(6,9): error TS5102: Option &#x27;baseUrl&#x27; has been removed. Please remove it from your configuration.
>   Use &#x27;&quot;paths&quot;: {&quot;*&quot;: [&quot;./*&quot;]}&#x27; instead.
> ninja: build stopped: subcommand failed.</pre>
>
>
> imgbrd-grabber
> <pre>for more information.
> Detected locale &quot;C&quot; with character encoding &quot;ANSI_X3.4-1968&quot;, which is not UTF-8.
> Qt depends on a UTF-8 locale, and has switched to &quot;C.UTF-8&quot; instead.
> If this causes problems, reconfigure your locale. See the locale(1) manual
> for more information.
> Updating &#x27;/build/source/src/build/languages/Vietnamese.qm&#x27;...
>     Generated 0 translation(s) (0 finished and 0 unfinished)
>     Ignored 1152 untranslated source text(s)
> Updating &#x27;/build/source/src/build/languages/Ukrainian.qm&#x27;...
>     Generated 1149 translation(s) (1149 finished and 0 unfinished)
>     Ignored 3 untranslated source text(s)
> Detected locale &quot;C&quot; with character encoding &quot;ANSI_X3.4-1968&quot;, which is not UTF-8.
> Qt depends on a UTF-8 locale, and has switched to &quot;C.UTF-8&quot; instead.
> If this causes problems, reconfigure your locale. See the locale(1) manual
> for more information.
> Updating &#x27;/build/source/src/build/languages/YourLanguage.qm&#x27;...
>     Generated 0 translation(s) (0 finished and 0 unfinished)
>     Ignored 1152 untranslated source text(s)
> [  8%] Built target General_translations
> make: *** [Makefile:166: all] Error 2</pre>
>
>
> kdePackages.karousel
> <pre>  src/tests/tsconfig.json:4:9 - File is matched by include pattern specified here.
>     4         &quot;../lib/**/*&quot;,
>               ~~~~~~~~~~~~~
>
> error TS6059: File &#x27;/build/source/src/lib/world/clientState/TiledMinimized.ts&#x27; is not under &#x27;rootDir&#x27; &#x27;/build/source/src/tests&#x27;. &#x27;rootDir&#x27; is expected to contain all source files.
>   The file is in the program because:
>     Matched by include pattern &#x27;../lib/**/*&#x27; in &#x27;/build/source/src/tests/tsconfig.json&#x27;
>   src/tests/tsconfig.json:4:9 - File is matched by include pattern specified here.
>     4         &quot;../lib/**/*&quot;,
>               ~~~~~~~~~~~~~
>
> src/tsconfig.json:5:19 - error TS6046: Argument for &#x27;--module&#x27; option must be: &#x27;commonjs&#x27;, &#x27;es6&#x27;, &#x27;es2015&#x27;, &#x27;es2020&#x27;, &#x27;es2022&#x27;, &#x27;esnext&#x27;, &#x27;node16&#x27;, &#x27;node18&#x27;, &#x27;node20&#x27;, &#x27;nodenext&#x27;, &#x27;preserve&#x27;.
>
> 5         &quot;module&quot;: &quot;none&quot;,
>                     ~~~~~~
>
>
> Found 57 errors in the same file, starting at: src/tsconfig.json:5
>
> make: *** [Makefile:20: test] Error 2</pre>
>
>
> mcp-server-filesystem
> <pre>npm error index.ts(9,31): error TS2591: Cannot find name &#x27;url&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(16,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(18,28): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(19,9): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(20,65): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(75,45): error TS7006: Parameter &#x27;line&#x27; implicitly has an &#x27;any&#x27; type.
> npm error index.ts(76,51): error TS7006: Parameter &#x27;line&#x27; implicitly has an &#x27;any&#x27; type.
> npm error index.ts(601,3): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm error Lifecycle script `build` failed with error:
> npm error npm error code 2
> npm error npm error path /build/source/src/memory
> npm error npm error workspace @modelcontextprotocol/server-memory@0.6.3
> npm error npm error location /build/source/src/memory
> npm error npm error command failed
> npm error npm error command sh -c tsc &amp;&amp; shx chmod +x dist/*.js
> npm error Log files were not written due to an error writing to the directory: /nix/store/s1jcal6wjxsn9ajvp0v7a7my4wrf7jkn-mcp-server-filesystem-2026.8.18-npm-deps/_logs
> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
>
>
> mcp-server-memory
> <pre>npm error path-utils.ts(52,6): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-utils.ts(82,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-utils.ts(106,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-validation.ts(1,18): error TS2591: Cannot find name &#x27;path&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(1,44): error TS2591: Cannot find name &#x27;fs&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(2,18): error TS2591: Cannot find name &#x27;path&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(3,16): error TS2591: Cannot find name &#x27;os&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(6,31): error TS2591: Cannot find name &#x27;url&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm error Lifecycle script `build` failed with error:
> npm error npm error code 2
> npm error npm error path /build/source/src/filesystem
> npm error npm error workspace @modelcontextprotocol/server-filesystem@0.6.3
> npm error npm error location /build/source/src/filesystem
> npm error npm error command failed
> npm error npm error command sh -c tsc &amp;&amp; shx chmod +x dist/*.js
> npm error Log files were not written due to an error writing to the directory: /nix/store/wsi9nrrpy7p0w7739c6gv3vdprzlic78-mcp-server-memory-2026.8.18-npm-deps/_logs
> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
>
>
> mcp-server-sequential-thinking
> <pre>npm error path-utils.ts(52,6): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-utils.ts(82,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-utils.ts(106,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-validation.ts(1,18): error TS2591: Cannot find name &#x27;path&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(1,44): error TS2591: Cannot find name &#x27;fs&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(2,18): error TS2591: Cannot find name &#x27;path&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(3,16): error TS2591: Cannot find name &#x27;os&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(6,31): error TS2591: Cannot find name &#x27;url&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm error Lifecycle script `build` failed with error:
> npm error npm error code 2
> npm error npm error path /build/source/src/filesystem
> npm error npm error workspace @modelcontextprotocol/server-filesystem@0.6.3
> npm error npm error location /build/source/src/filesystem
> npm error npm error command failed
> npm error npm error command sh -c tsc &amp;&amp; shx chmod +x dist/*.js
> npm error Log files were not written due to an error writing to the directory: /nix/store/y5617cf64cnh8cbzargqaaknskhghf7a-mcp-server-sequential-thinking-2026.8.18-npm-deps/_logs
> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
>
>
> opcua-commander
> <pre>14     &quot;baseUrl&quot;: &quot;.&quot;,
>        ~~~~~~~~~
>
> tsconfig.json:17:11 - error TS5090: Non-relative paths are not allowed. Did you forget a leading &#x27;./&#x27;?
>
> 17           &quot;node_modules/*&quot;,
>              ~~~~~~~~~~~~~~~~
>
>
> Found 4 errors in the same file, starting at: tsconfig.json:4
>
>
> ERROR: `npm run build [...]` failed
>
> Here are a few things you can try, depending on the error:
> 1. Make sure your build script (build) exists
>   If there is none, set `dontNpmBuild = true`.
> 2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
>   See https://github.com/webpack/webpack/issues/14532 for more information.
> </pre>
>
>
> vscode-css-languageserver
> <pre>npm warn Unknown project config &quot;timeout&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> rebuilt dependencies successfully
> patching script interpreter paths in node_modules
> Finished npmConfigHook
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
> Running phase: configurePhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
> no configure script, doing nothing
> Running phase: buildPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
> tsconfig.json:4:3 - error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./src&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>   Visit https://aka.ms/ts6 for migration information.
>
> 4   &quot;outDir&quot;: &quot;./out&quot;,
>     ~~~~~~~~
>
>
> Found 1 error in tsconfig.json:4
> </pre>
>
>
> weylus
> <pre>   Compiling simdutf8 v0.1.5
>    Compiling tracing-subscriber v0.3.20
>    Compiling fastwebsockets v0.8.0
>    Compiling handlebars v6.3.2
>    Compiling toml v0.9.5
>    Compiling pnet_datalink v0.35.0
>    Compiling dbus v0.9.9
>    Compiling gstreamer-video v0.24.1
>    Compiling gstreamer-app v0.24.0
> warning: weylus@0.11.4: tsc failed with exitcode: 2
> error: failed to run custom build command for `weylus v0.11.4 (/build/source)`
>
> Caused by:
>   process didn&#x27;t exit successfully: `/build/source/target/release/build/weylus-c0d51fc403904555/build-script-build` (exit status: 2)
>   --- stdout
>   cargo:rerun-if-changed=ts/lib.ts
>   tsconfig.json(6,5): error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./ts&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>     Visit https://aka.ms/ts6 for migration information.
>   cargo:warning=tsc failed with exitcode: 2
> warning: build failed, waiting for other jobs to finish...</pre>
>
>
>
> ---
> ### `aarch64-linux`
>
>   :x: 15 packages failed to build:
>
>
- ags_1
>
- convertx
>
- decibels
>
- github-desktop
>
- gnome-weather
>
- imgbrd-grabber
>
- kdePackages.karousel
>
- mcp-server-filesystem
>
- mcp-server-memory
>
- mcp-server-sequential-thinking
>
- mediaharbor
>
- opcua-commander
>
- vscode-css-languageserver
>
- vscode-json-languageserver
>
- weylus
>
>
>
>   :white_check_mark: 16 packages built:
>
>
- adw-bluetooth
>
- angular-language-server
>
- authentik
>
- autobrr
>
- element-desktop
>
- gnomeExtensions.pop-shell
>
- haskellPackages.aeson-typescript
>
- haskellPackages.servant-typescript
>
- ignition
>
- mqtt-explorer
>
- qui
>
- spectral-language-server
>
- surrealist
>
- typescript
>
- typescript-language-server
>
- ycmd
>
>
>
>
> ---
>
> Error logs: `aarch64-linux`
>
> ags_1
> <pre>build flags: -j4
> [1/22] Generating src/typescript-compile with a custom command
> FAILED: [code=2] src/tsc-output
> /nix/store/4j6vvddf820as3dl22549fqarqizdv3a-typescript-7.0.2/bin/tsc --outDir /build/source/build/tsc-out
> ../tsconfig.json(10,9): error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./src&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>   Visit https://aka.ms/ts6 for migration information.
> ../tsconfig.json(12,29): error TS5108: Option &#x27;moduleResolution=node10&#x27; has been removed. Please remove it from your configuration.
> ../tsconfig.json(13,9): error TS5102: Option &#x27;baseUrl&#x27; has been removed. Please remove it from your configuration.
>   Use &#x27;&quot;paths&quot;: {&quot;*&quot;: [&quot;./*&quot;]}&#x27; instead.
> [2/22] Generating GObject enum file subprojects/gvc/gvc-enum-types.c (wrapped by meson because command contains newlines, to capture output)
> [3/22] Generating GObject enum file subprojects/gvc/gvc-enum-types.h (wrapped by meson because command contains newlines, to capture output)
> [4/22] Compiling C object subprojects/gutils/libgutils.so.p/pam.c.o
> ../subprojects/gutils/pam.c: In function &#x27;auth_thread&#x27;:
> ../subprojects/gutils/pam.c:50:34: warning: unused parameter &#x27;object&#x27; [-Wunused-parameter]
>    50 |                   gpointer       object,
>       |                   ~~~~~~~~~~~~~~~^~~~~~
> ../subprojects/gutils/pam.c:52:34: warning: unused parameter &#x27;cancellable&#x27; [-Wunused-parameter]
>    52 |                   GCancellable  *cancellable) {
>       |                   ~~~~~~~~~~~~~~~^~~~~~~~~~~
> ninja: build stopped: subcommand failed.</pre>
>
>
> convertx
> <pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
> unpacking source archive /nix/store/530rjhvk8n4vpchm9xjbxx43avxm7plj-source
> source root is source
> Running phase: patchPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
> Running phase: buildPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
> ≈ tailwindcss v4.3.3
>
> Done in 348ms
> tsconfig.json:13:5 - error TS5102: Option &#x27;downlevelIteration&#x27; has been removed. Please remove it from your configuration.
>
> 13     &quot;downlevelIteration&quot;: true,
>        ~~~~~~~~~~~~~~~~~~~~
>
>
> Found 1 error in tsconfig.json:13
> </pre>
>
>
> decibels
> <pre>[29/60] Building translation po/kab/LC_MESSAGES/org.gnome.Decibels-kab.mo
> [30/60] Building translation po/kk/LC_MESSAGES/org.gnome.Decibels-kk.mo
> [31/60] Building translation po/ko/LC_MESSAGES/org.gnome.Decibels-ko.mo
> [32/60] Building translation po/kw/LC_MESSAGES/org.gnome.Decibels-kw.mo
> [33/60] Building translation po/lt/LC_MESSAGES/org.gnome.Decibels-lt.mo
> [34/60] Generating src/typescript-compile with a custom command
> FAILED: [code=2] src/application.js src/drag-overlay.js src/empty.js src/error.js src/header.js src/main.js src/mpris.js src/playback-rate-button.js src/player.js src/stream.js src/volume-button.js src/waveform-bar-chart.js src/waveform-generator.js src/waveform-scale.js src/window.js
> /nix/store/4j6vvddf820as3dl22549fqarqizdv3a-typescript-7.0.2/bin/tsc --project ../tsconfig.json --outDir src
> ../tsconfig.json(10,5): error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./src&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>   Visit https://aka.ms/ts6 for migration information.
> ../tsconfig.json(12,25): error TS5108: Option &#x27;moduleResolution=node10&#x27; has been removed. Please remove it from your configuration.
> ../tsconfig.json(13,5): error TS5102: Option &#x27;baseUrl&#x27; has been removed. Please remove it from your configuration.
>   Use &#x27;&quot;paths&quot;: {&quot;*&quot;: [&quot;./*&quot;]}&#x27; instead.
> ../tsconfig.json(16,9): error TS5090: Non-relative paths are not allowed. Did you forget a leading &#x27;./&#x27;?
> ../tsconfig.json(17,9): error TS5090: Non-relative paths are not allowed. Did you forget a leading &#x27;./&#x27;?
> ../tsconfig.json(18,9): error TS5090: Non-relative paths are not allowed. Did you forget a leading &#x27;./&#x27;?
> [35/60] Building translation po/nb/LC_MESSAGES/org.gnome.Decibels-nb.mo
> [36/60] Building translation po/ne/LC_MESSAGES/org.gnome.Decibels-ne.mo
> [37/60] Generating data/blueprints with a custom command
> ninja: build stopped: subcommand failed.</pre>
>
>
> github-desktop
> <pre>gyp info spawn args [ &#x27;BUILDTYPE=Release&#x27;, &#x27;-C&#x27;, &#x27;build&#x27; ]
>   COPY Release/desktop-notifications.node
> make: Leaving directory &#x27;/build/source/app/node_modules/desktop-notifications/build&#x27;
> gyp info ok
> tsconfig.json:4:25 - error TS5108: Option &#x27;moduleResolution=node10&#x27; has been removed. Please remove it from your configuration.
>
> 4     &quot;moduleResolution&quot;: &quot;node&quot;,
>                           ~~~~~~
>
> tsconfig.json:16:5 - error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./lib&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>   Visit https://aka.ms/ts6 for migration information.
>
> 16     &quot;outDir&quot;: &quot;./dist&quot;,
>        ~~~~~~~~
>
>
> Found 2 errors in the same file, starting at: tsconfig.json:4
>
> error Command failed with exit code 2.
> info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
>
>
> gnome-weather
> <pre>[77/91] Building translation po/ta/LC_MESSAGES/org.gnome.Weather-ta.mo
> [78/91] Building translation po/te/LC_MESSAGES/org.gnome.Weather-te.mo
> [79/91] Building translation po/th/LC_MESSAGES/org.gnome.Weather-th.mo
> [80/91] Building translation po/tg/LC_MESSAGES/org.gnome.Weather-tg.mo
> [81/91] Building translation po/tr/LC_MESSAGES/org.gnome.Weather-tr.mo
> [82/91] Building translation po/ug/LC_MESSAGES/org.gnome.Weather-ug.mo
> [83/91] Building translation po/uk/LC_MESSAGES/org.gnome.Weather-uk.mo
> [84/91] Building translation po/vi/LC_MESSAGES/org.gnome.Weather-vi.mo
> [85/91] Building translation po/uz/LC_MESSAGES/org.gnome.Weather-uz.mo
> [86/91] Building translation po/zh_HK/LC_MESSAGES/org.gnome.Weather-zh_HK.mo
> [87/91] Building translation po/zh_CN/LC_MESSAGES/org.gnome.Weather-zh_CN.mo
> [88/91] Building translation po/zh_TW/LC_MESSAGES/org.gnome.Weather-zh_TW.mo
> [89/91] Generating src/typescript-compile with a custom command
> FAILED: [code=2] src/tsc-output
> /nix/store/4j6vvddf820as3dl22549fqarqizdv3a-typescript-7.0.2/bin/tsc --project ../tsconfig.json --outDir /build/gnome-weather-50.0/build/tsc-out
> ../tsconfig.json(2,5): error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./src&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>   Visit https://aka.ms/ts6 for migration information.
> ../tsconfig.json(6,9): error TS5102: Option &#x27;baseUrl&#x27; has been removed. Please remove it from your configuration.
>   Use &#x27;&quot;paths&quot;: {&quot;*&quot;: [&quot;./*&quot;]}&#x27; instead.
> ninja: build stopped: subcommand failed.</pre>
>
>
> imgbrd-grabber
> <pre>Detected locale &quot;C&quot; with character encoding &quot;ANSI_X3.4-1968&quot;, which is not UTF-8.
> Qt depends on a UTF-8 locale, and has switched to &quot;C.UTF-8&quot; instead.
> If this causes problems, reconfigure your locale. See the locale(1) manual
> for more information.
> [  8%] Generating YourLanguage.qm
> Updating &#x27;/build/source/src/build/languages/Ukrainian.qm&#x27;...
>     Generated 1149 translation(s) (1149 finished and 0 unfinished)
>     Ignored 3 untranslated source text(s)
> Detected locale &quot;C&quot; with character encoding &quot;ANSI_X3.4-1968&quot;, which is not UTF-8.
> Qt depends on a UTF-8 locale, and has switched to &quot;C.UTF-8&quot; instead.
> If this causes problems, reconfigure your locale. See the locale(1) manual
> for more information.
> Updating &#x27;/build/source/src/build/languages/Vietnamese.qm&#x27;...
>     Generated 0 translation(s) (0 finished and 0 unfinished)
>     Ignored 1152 untranslated source text(s)
> Updating &#x27;/build/source/src/build/languages/YourLanguage.qm&#x27;...
>     Generated 0 translation(s) (0 finished and 0 unfinished)
>     Ignored 1152 untranslated source text(s)
> [  8%] Built target General_translations
> make: *** [Makefile:166: all] Error 2</pre>
>
>
> kdePackages.karousel
> <pre>  src/tests/tsconfig.json:4:9 - File is matched by include pattern specified here.
>     4         &quot;../lib/**/*&quot;,
>               ~~~~~~~~~~~~~
>
> error TS6059: File &#x27;/build/source/src/lib/world/clientState/TiledMinimized.ts&#x27; is not under &#x27;rootDir&#x27; &#x27;/build/source/src/tests&#x27;. &#x27;rootDir&#x27; is expected to contain all source files.
>   The file is in the program because:
>     Matched by include pattern &#x27;../lib/**/*&#x27; in &#x27;/build/source/src/tests/tsconfig.json&#x27;
>   src/tests/tsconfig.json:4:9 - File is matched by include pattern specified here.
>     4         &quot;../lib/**/*&quot;,
>               ~~~~~~~~~~~~~
>
> src/tsconfig.json:5:19 - error TS6046: Argument for &#x27;--module&#x27; option must be: &#x27;commonjs&#x27;, &#x27;es6&#x27;, &#x27;es2015&#x27;, &#x27;es2020&#x27;, &#x27;es2022&#x27;, &#x27;esnext&#x27;, &#x27;node16&#x27;, &#x27;node18&#x27;, &#x27;node20&#x27;, &#x27;nodenext&#x27;, &#x27;preserve&#x27;.
>
> 5         &quot;module&quot;: &quot;none&quot;,
>                     ~~~~~~
>
>
> Found 57 errors in the same file, starting at: src/tsconfig.json:5
>
> make: *** [Makefile:20: test] Error 2</pre>
>
>
> mcp-server-filesystem
> <pre>npm error index.ts(9,31): error TS2591: Cannot find name &#x27;url&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(16,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(18,28): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(19,9): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(20,65): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(75,45): error TS7006: Parameter &#x27;line&#x27; implicitly has an &#x27;any&#x27; type.
> npm error index.ts(76,51): error TS7006: Parameter &#x27;line&#x27; implicitly has an &#x27;any&#x27; type.
> npm error index.ts(601,3): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm error Lifecycle script `build` failed with error:
> npm error npm error code 2
> npm error npm error path /build/source/src/memory
> npm error npm error workspace @modelcontextprotocol/server-memory@0.6.3
> npm error npm error location /build/source/src/memory
> npm error npm error command failed
> npm error npm error command sh -c tsc &amp;&amp; shx chmod +x dist/*.js
> npm error Log files were not written due to an error writing to the directory: /nix/store/s1jcal6wjxsn9ajvp0v7a7my4wrf7jkn-mcp-server-filesystem-2026.8.18-npm-deps/_logs
> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
>
>
> mcp-server-memory
> <pre>npm error index.ts(9,31): error TS2591: Cannot find name &#x27;url&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(16,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(18,28): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(19,9): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(20,65): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(75,45): error TS7006: Parameter &#x27;line&#x27; implicitly has an &#x27;any&#x27; type.
> npm error index.ts(76,51): error TS7006: Parameter &#x27;line&#x27; implicitly has an &#x27;any&#x27; type.
> npm error index.ts(601,3): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm error Lifecycle script `build` failed with error:
> npm error npm error code 2
> npm error npm error path /build/source/src/memory
> npm error npm error workspace @modelcontextprotocol/server-memory@0.6.3
> npm error npm error location /build/source/src/memory
> npm error npm error command failed
> npm error npm error command sh -c tsc &amp;&amp; shx chmod +x dist/*.js
> npm error Log files were not written due to an error writing to the directory: /nix/store/wsi9nrrpy7p0w7739c6gv3vdprzlic78-mcp-server-memory-2026.8.18-npm-deps/_logs
> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
>
>
> mcp-server-sequential-thinking
> <pre>npm error index.ts(9,31): error TS2591: Cannot find name &#x27;url&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(16,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(18,28): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(19,9): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(20,65): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error index.ts(75,45): error TS7006: Parameter &#x27;line&#x27; implicitly has an &#x27;any&#x27; type.
> npm error index.ts(76,51): error TS7006: Parameter &#x27;line&#x27; implicitly has an &#x27;any&#x27; type.
> npm error index.ts(601,3): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm error Lifecycle script `build` failed with error:
> npm error npm error code 2
> npm error npm error path /build/source/src/memory
> npm error npm error workspace @modelcontextprotocol/server-memory@0.6.3
> npm error npm error location /build/source/src/memory
> npm error npm error command failed
> npm error npm error command sh -c tsc &amp;&amp; shx chmod +x dist/*.js
> npm error Log files were not written due to an error writing to the directory: /nix/store/y5617cf64cnh8cbzargqaaknskhghf7a-mcp-server-sequential-thinking-2026.8.18-npm-deps/_logs
> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
>
>
> mediaharbor
> <pre>
> test result: ok. 23 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
>
>    Doc-tests mediaharbor_core
>
> running 0 tests
>
> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
>
> Finished cargoCheckHook
> checkPhase completed in 4 minutes 45 seconds
> Running phase: glibPreInstallPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
> Running phase: glibPreInstallPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
> Running phase: glibPreInstallPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
> Running phase: installPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
> install: cannot stat &#x27;target/x86_64-unknown-linux-gnu/release/mediaharbor&#x27;: No such file or directory</pre>
>
>
> opcua-commander
> <pre>14     &quot;baseUrl&quot;: &quot;.&quot;,
>        ~~~~~~~~~
>
> tsconfig.json:17:11 - error TS5090: Non-relative paths are not allowed. Did you forget a leading &#x27;./&#x27;?
>
> 17           &quot;node_modules/*&quot;,
>              ~~~~~~~~~~~~~~~~
>
>
> Found 4 errors in the same file, starting at: tsconfig.json:4
>
>
> ERROR: `npm run build [...]` failed
>
> Here are a few things you can try, depending on the error:
> 1. Make sure your build script (build) exists
>   If there is none, set `dontNpmBuild = true`.
> 2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
>   See https://github.com/webpack/webpack/issues/14532 for more information.
> </pre>
>
>
> vscode-css-languageserver
> <pre>npm warn Unknown project config &quot;timeout&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> rebuilt dependencies successfully
> patching script interpreter paths in node_modules
> Finished npmConfigHook
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
> Running phase: configurePhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
> no configure script, doing nothing
> Running phase: buildPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
> tsconfig.json:4:3 - error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./src&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>   Visit https://aka.ms/ts6 for migration information.
>
> 4   &quot;outDir&quot;: &quot;./out&quot;,
>     ~~~~~~~~
>
>
> Found 1 error in tsconfig.json:4
> </pre>
>
>
> weylus
> <pre>   Compiling toml_writer v1.0.2
>    Compiling fastwebsockets v0.8.0
>    Compiling toml v0.9.5
>    Compiling handlebars v6.3.2
>    Compiling tracing-subscriber v0.3.20
>    Compiling pnet_datalink v0.35.0
>    Compiling dbus v0.9.9
>    Compiling gstreamer-video v0.24.1
>    Compiling gstreamer-app v0.24.0
> warning: weylus@0.11.4: tsc failed with exitcode: 2
> error: failed to run custom build command for `weylus v0.11.4 (/build/source)`
>
> Caused by:
>   process didn&#x27;t exit successfully: `/build/source/target/release/build/weylus-11099437fb1386ba/build-script-build` (exit status: 2)
>   --- stdout
>   cargo:rerun-if-changed=ts/lib.ts
>   tsconfig.json(6,5): error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./ts&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>     Visit https://aka.ms/ts6 for migration information.
>   cargo:warning=tsc failed with exitcode: 2
> warning: build failed, waiting for other jobs to finish...</pre>
>
>
>
> ---
> ### `aarch64-darwin`
>
>   :x: 9 packages failed to build:
>
>
- gnome-weather
>
- imgbrd-grabber
>
- mcp-server-filesystem
>
- mcp-server-memory
>
- mcp-server-sequential-thinking
>
- opcua-commander
>
- vscode-css-languageserver
>
- vscode-json-languageserver
>
- weylus
>
>
>
>   :white_check_mark: 11 packages built:
>
>
- angular-language-server
>
- autobrr
>
- element-desktop
>
- haskellPackages.aeson-typescript
>
- haskellPackages.servant-typescript
>
- mqtt-explorer
>
- qui
>
- spectral-language-server
>
- typescript
>
- typescript-language-server
>
- ycmd
>
>
>
>
> ---
>
> Error logs: `aarch64-darwin`
>
> gnome-weather
> <pre>[5/91] Building translation po/af/LC_MESSAGES/org.gnome.Weather-af.mo
> [6/91] Merging translations for data/org.gnome.Weather.metainfo.xml
> [7/91] Building translation po/an/LC_MESSAGES/org.gnome.Weather-an.mo
> [8/91] Building translation po/ar/LC_MESSAGES/org.gnome.Weather-ar.mo
> [9/91] Building translation po/as/LC_MESSAGES/org.gnome.Weather-as.mo
> [10/91] Building translation po/az/LC_MESSAGES/org.gnome.Weather-az.mo
> [11/91] Building translation po/be/LC_MESSAGES/org.gnome.Weather-be.mo
> [12/91] Building translation po/be@latin/LC_MESSAGES/org.gnome.Weather-be@latin.mo
> [13/91] Building translation po/bg/LC_MESSAGES/org.gnome.Weather-bg.mo
> [14/91] Building translation po/bn/LC_MESSAGES/org.gnome.Weather-bn.mo
> [15/91] Generating src/typescript-compile with a custom command
> FAILED: [code=2] src/tsc-output
> /nix/store/1m9k2vcbqclw2377s2bh8j7f9n7qz0zw-typescript-7.0.2/bin/tsc --project ../tsconfig.json --outDir /nix/var/nix/builds/nix-3935-1701887750/gnome-weather-50.0/build/tsc-out
> ../tsconfig.json(2,5): error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./src&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>   Visit https://aka.ms/ts6 for migration information.
> ../tsconfig.json(6,9): error TS5102: Option &#x27;baseUrl&#x27; has been removed. Please remove it from your configuration.
>   Use &#x27;&quot;paths&quot;: {&quot;*&quot;: [&quot;./*&quot;]}&#x27; instead.
> [16/91] Building translation po/bn_IN/LC_MESSAGES/org.gnome.Weather-bn_IN.mo
> [17/91] Building translation po/bs/LC_MESSAGES/org.gnome.Weather-bs.mo
> ninja: build stopped: subcommand failed.</pre>
>
>
> imgbrd-grabber
> <pre>    Generated 1096 translation(s) (1092 finished and 4 unfinished)
>     Ignored 56 untranslated source text(s)
> [  8%] Generating Turkish.qm
> [  8%] Generating Ukrainian.qm
> [  8%] Generating Vietnamese.qm
> Updating &#x27;/nix/var/nix/builds/nix-3935-1701887745/source/src/build/languages/Turkish.qm&#x27;...
> Updating &#x27;/nix/var/nix/builds/nix-3935-1701887745/source/src/build/languages/Vietnamese.qm&#x27;...
>     Generated 0 translation(s) (0 finished and 0 unfinished)
>     Ignored 1152 untranslated source text(s)
>     Generated 1130 translation(s) (1130 finished and 0 unfinished)
>     Ignored 22 untranslated source text(s)
> Updating &#x27;/nix/var/nix/builds/nix-3935-1701887745/source/src/build/languages/Ukrainian.qm&#x27;...
>     Generated 1149 translation(s) (1149 finished and 0 unfinished)
>     Ignored 3 untranslated source text(s)
> [  8%] Generating YourLanguage.qm
> Updating &#x27;/nix/var/nix/builds/nix-3935-1701887745/source/src/build/languages/YourLanguage.qm&#x27;...
>     Generated 0 translation(s) (0 finished and 0 unfinished)
>     Ignored 1152 untranslated source text(s)
> [  8%] Built target General_translations
> make: *** [Makefile:166: all] Error 2</pre>
>
>
> mcp-server-filesystem
> <pre>npm error path-utils.ts(52,6): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-utils.ts(82,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-utils.ts(106,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-validation.ts(1,18): error TS2591: Cannot find name &#x27;path&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(1,44): error TS2591: Cannot find name &#x27;fs&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(2,18): error TS2591: Cannot find name &#x27;path&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(3,16): error TS2591: Cannot find name &#x27;os&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(6,31): error TS2591: Cannot find name &#x27;url&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm error Lifecycle script `build` failed with error:
> npm error npm error code 2
> npm error npm error path /nix/var/nix/builds/nix-3935-1701887752/source/src/filesystem
> npm error npm error workspace @modelcontextprotocol/server-filesystem@0.6.3
> npm error npm error location /nix/var/nix/builds/nix-3935-1701887752/source/src/filesystem
> npm error npm error command failed
> npm error npm error command sh -c tsc &amp;&amp; shx chmod +x dist/*.js
> npm error Log files were not written due to an error writing to the directory: /nix/store/s1jcal6wjxsn9ajvp0v7a7my4wrf7jkn-mcp-server-filesystem-2026.8.18-npm-deps/_logs
> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
>
>
> mcp-server-memory
> <pre>npm error path-utils.ts(52,6): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-utils.ts(82,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-utils.ts(106,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-validation.ts(1,18): error TS2591: Cannot find name &#x27;path&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(1,44): error TS2591: Cannot find name &#x27;fs&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(2,18): error TS2591: Cannot find name &#x27;path&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(3,16): error TS2591: Cannot find name &#x27;os&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(6,31): error TS2591: Cannot find name &#x27;url&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm error Lifecycle script `build` failed with error:
> npm error npm error code 2
> npm error npm error path /nix/var/nix/builds/nix-3935-1701887746/source/src/filesystem
> npm error npm error workspace @modelcontextprotocol/server-filesystem@0.6.3
> npm error npm error location /nix/var/nix/builds/nix-3935-1701887746/source/src/filesystem
> npm error npm error command failed
> npm error npm error command sh -c tsc &amp;&amp; shx chmod +x dist/*.js
> npm error Log files were not written due to an error writing to the directory: /nix/store/wsi9nrrpy7p0w7739c6gv3vdprzlic78-mcp-server-memory-2026.8.18-npm-deps/_logs
> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
>
>
> mcp-server-sequential-thinking
> <pre>npm error path-utils.ts(52,6): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-utils.ts(82,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-utils.ts(106,7): error TS2591: Cannot find name &#x27;process&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error path-validation.ts(1,18): error TS2591: Cannot find name &#x27;path&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(1,44): error TS2591: Cannot find name &#x27;fs&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(2,18): error TS2591: Cannot find name &#x27;path&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(3,16): error TS2591: Cannot find name &#x27;os&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error roots-utils.ts(6,31): error TS2591: Cannot find name &#x27;url&#x27;. Do you need to install type definitions for node? Try `npm i --save-dev @types/node` and then add &#x27;node&#x27; to the types field in your tsconfig.
> npm error npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> npm error npm error Lifecycle script `build` failed with error:
> npm error npm error code 2
> npm error npm error path /nix/var/nix/builds/nix-3935-1701887754/source/src/filesystem
> npm error npm error workspace @modelcontextprotocol/server-filesystem@0.6.3
> npm error npm error location /nix/var/nix/builds/nix-3935-1701887754/source/src/filesystem
> npm error npm error command failed
> npm error npm error command sh -c tsc &amp;&amp; shx chmod +x dist/*.js
> npm error Log files were not written due to an error writing to the directory: /nix/store/y5617cf64cnh8cbzargqaaknskhghf7a-mcp-server-sequential-thinking-2026.8.18-npm-deps/_logs
> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
>
>
> opcua-commander
> <pre>14     &quot;baseUrl&quot;: &quot;.&quot;,
>        ~~~~~~~~~
>
> tsconfig.json:17:11 - error TS5090: Non-relative paths are not allowed. Did you forget a leading &#x27;./&#x27;?
>
> 17           &quot;node_modules/*&quot;,
>              ~~~~~~~~~~~~~~~~
>
>
> Found 4 errors in the same file, starting at: tsconfig.json:4
>
>
> ERROR: `npm run build [...]` failed
>
> Here are a few things you can try, depending on the error:
> 1. Make sure your build script (build) exists
>   If there is none, set `dontNpmBuild = true`.
> 2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
>   See https://github.com/webpack/webpack/issues/14532 for more information.
> </pre>
>
>
> vscode-css-languageserver
> <pre>npm warn Unknown project config &quot;timeout&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
> rebuilt dependencies successfully
> patching script interpreter paths in node_modules
> Finished npmConfigHook
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
> Running phase: configurePhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
> no configure script, doing nothing
> Running phase: buildPhase
> @nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
> tsconfig.json:4:3 - error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./src&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>   Visit https://aka.ms/ts6 for migration information.
>
> 4   &quot;outDir&quot;: &quot;./out&quot;,
>     ~~~~~~~~
>
>
> Found 1 error in tsconfig.json:4
> </pre>
>
>
> weylus
> <pre>   Compiling utf-8 v0.7.6
>    Compiling fastwebsockets v0.8.0
>    Compiling toml v0.9.5
>    Compiling handlebars v6.3.2
>    Compiling tracing-subscriber v0.3.20
>    Compiling fltk-theme v0.7.9
>    Compiling pnet_datalink v0.35.0
>    Compiling core-graphics v0.24.0
>    Compiling clap_complete v4.5.57
> warning: weylus@0.11.4: tsc failed with exitcode: 2
> error: failed to run custom build command for `weylus v0.11.4 (/nix/var/nix/builds/nix-3935-1701887761/source)`
>
> Caused by:
>   process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-3935-1701887761/source/target/release/build/weylus-0e390d2916ede96f/build-script-build` (exit status: 2)
>   --- stdout
>   cargo:rerun-if-changed=ts/lib.ts
>   tsconfig.json(6,5): error TS5011: The common source directory of &#x27;tsconfig.json&#x27; is &#x27;./ts&#x27;. The &#x27;rootDir&#x27; setting must be explicitly set to this or another path to adjust your output&#x27;s file layout.
>     Visit https://aka.ms/ts6 for migration information.
>   cargo:warning=tsc failed with exitcode: 2
> warning: build failed, waiting for other jobs to finish...</pre>
>
>
>

That's what I thought. I appreciate you getting back to me so quickly. I can split them up by version and update the breaking packages to use the older versions. I'll ping you again when that's done hopefully at some point later today.
