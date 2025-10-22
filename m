From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] crystal_1_18: init at 1.18.2
Date: Wed, 22 Oct 2025 12:16:23 +0000
Message-ID: <453209.r3365515607@nixpkgs.nixlore.dev>
In-Reply-To: <453209@nixpkgs.nixlore.dev>
References: <453209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453209#pullrequestreview-3365515607
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I do not think these nixpkgs-review failures relate to the changes in this PR.

* The `oq` failure might be due to a flaky test.
* The `ahk_x11` failure is already present in master.

While the following updates would be beneficial, I will defer these topics to the package maintainers and committers:

* Add comments to the packages to explain why the Crystal dependency was pinned to an older version.
* Adjust the commit history to follow conventions, or squash the commits.

Otherwise, LGTM :+1:

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453209`
Commit: `78021c7da86d183b3ed85bda08c57e04151bc4c6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ahk_x11

  :white_check_mark: 22 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- coverage-reporter
- crystal (crystal_1_18)
- crystal.bin (crystal_1_18.bin)
- crystal.lib (crystal_1_18.lib)
- crystal2nix
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-linux`

ahk_x11
<pre>warn - Gio::ActionEntry padding field - Unknown conversion to crystal for fixed size array.
warn - Gio::DBusInterfaceVTable padding field - Unknown conversion to crystal for fixed size array.
warn - Gio::DBusSubtreeVTable padding field - Unknown conversion to crystal for fixed size array.
warn - gdk_pixbuf_get_options - Unknown conversion to crystal for GHash
warn - Gdk - WMDecoration::All (0x1) doesn&#x27;t have all possible bits set (0x7f).
warn - Gdk - WMFunction::All (0x1) doesn&#x27;t have all possible bits set (0x3f).
info - Gtk - No binding config found for Atk-1.0.
warn - Settings#color-hash - Unknown conversion to crystal for GHash
info - Atspi - No binding config found for DBus-1.0.
warn - Atspi - Cache::All (0x3fffffff) doesn&#x27;t have all possible bits set (0x7fffffff).
warn - atspi_accessible_get_attributes - Unknown conversion to crystal for GHash
warn - atspi_document_get_attributes - Unknown conversion to crystal for GHash
warn - atspi_text_get_attribute_run - Unknown conversion to crystal for GHash
warn - atspi_text_get_attributes - Unknown conversion to crystal for GHash
warn - atspi_text_get_default_attributes - Unknown conversion to crystal for GHash
syntax error in &#x27;./harf_buzz-0.0/harf_buzz.cr:7846:20&#x27;: can&#x27;t use variable name &#x27;glyphs_before&#x27; inside assignment to variable &#x27;glyphs_before&#x27;
fatal - Error formating generated files at &#x27;/build/source/lib/gi-crystal/src/auto&#x27;.
make[1]: *** [Makefile:63: lib/configured] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:32: bin/ahk_x11] Error 2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- ahk_x11
- oq

  :white_check_mark: 21 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- coverage-reporter
- crystal (crystal_1_18)
- crystal.bin (crystal_1_18.bin)
- crystal.lib (crystal_1_18.lib)
- crystal2nix
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `aarch64-linux`

ahk_x11
<pre>warn - g_hash_table_ref - Unknown conversion to crystal for GHash
info - HarfBuzz - No binding config found for freetype2-2.0.
warn - HarfBuzz - Interface constant not supported.
info - Notify - No binding config found for GdkPixbuf-2.0.
info - GdkPixbuf - No binding config found for GModule-2.0.
warn - gdk_pixbuf_get_options - Unknown conversion to crystal for GHash
warn - g_cancellable_connect - Callback without user_data!
warn - Gio::ActionEntry padding field - Unknown conversion to crystal for fixed size array.
warn - Gio::DBusInterfaceVTable padding field - Unknown conversion to crystal for fixed size array.
warn - Gio::DBusSubtreeVTable padding field - Unknown conversion to crystal for fixed size array.
info - Gtk - No binding config found for Atk-1.0.
info - gtk_cairo_should_draw_window - No binding config found for cairo-1.0.
warn - Settings#color-hash - Unknown conversion to crystal for GHash
warn - Gdk - WMDecoration::All (0x1) doesn&#x27;t have all possible bits set (0x7f).
warn - Gdk - WMFunction::All (0x1) doesn&#x27;t have all possible bits set (0x3f).
syntax error in &#x27;./harf_buzz-0.0/harf_buzz.cr:7846:20&#x27;: can&#x27;t use variable name &#x27;glyphs_before&#x27; inside assignment to variable &#x27;glyphs_before&#x27;
fatal - Error formating generated files at &#x27;/build/source/lib/gi-crystal/src/auto&#x27;.
make[1]: *** [Makefile:63: lib/configured] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:32: bin/ahk_x11] Error 2</pre>

oq
<pre>         from /nix/store/77sdlmh5n7xlgskbfrdmwvci7c33355i-crystal-1.18.2-lib/crystal/crystal/event_loop/polling.cr:391 in &#x27;write&#x27;
         from /nix/store/77sdlmh5n7xlgskbfrdmwvci7c33355i-crystal-1.18.2-lib/crystal/crystal/system/file_descriptor.cr:39:5 in &#x27;system_write&#x27;
         from /nix/store/77sdlmh5n7xlgskbfrdmwvci7c33355i-crystal-1.18.2-lib/crystal/io/file_descriptor.cr:335:16 in &#x27;unbuffered_write&#x27;
         from /nix/store/77sdlmh5n7xlgskbfrdmwvci7c33355i-crystal-1.18.2-lib/crystal/io/buffered.cr:147:14 in &#x27;write&#x27;
         from /nix/store/77sdlmh5n7xlgskbfrdmwvci7c33355i-crystal-1.18.2-lib/crystal/io.cr:1179:7 in &#x27;copy&#x27;
         from /nix/store/77sdlmh5n7xlgskbfrdmwvci7c33355i-crystal-1.18.2-lib/crystal/process.cr:434:7 in &#x27;copy_io&#x27;
         from /nix/store/77sdlmh5n7xlgskbfrdmwvci7c33355i-crystal-1.18.2-lib/crystal/process.cr:430:11 in &#x27;copy_io:close_dst&#x27;
         from /nix/store/77sdlmh5n7xlgskbfrdmwvci7c33355i-crystal-1.18.2-lib/crystal/process.cr:345:15 in &#x27;-&gt;&#x27;
         from /nix/store/77sdlmh5n7xlgskbfrdmwvci7c33355i-crystal-1.18.2-lib/crystal/fiber.cr:170:11 in &#x27;run&#x27;
         from /nix/store/77sdlmh5n7xlgskbfrdmwvci7c33355i-crystal-1.18.2-lib/crystal/fiber.cr:105:3 in &#x27;-&gt;&#x27;
         from ???

Finished in 800.18 milliseconds
199 examples, 0 failures, 2 errors, 2 pending

Failed examples:

crystal spec spec/oq_spec.cr:293 # OQ with an invalid output format should return the error and correct exit code
crystal spec spec/converters/xml_spec.cr:367 # OQ::Converters::XML .deserialize Object with namespaces without --xmlns with --xml-namespace-alias should error</pre>

---
### `aarch64-darwin`

  :white_check_mark: 20 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- coverage-reporter
- crystal (crystal_1_18)
- crystal.bin (crystal_1_18.bin)
- crystal.lib (crystal_1_18.lib)
- crystal2nix
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- shards
- thicket
- tmuxPlugins.fingers

Reviewed-by: kachick <kachick@users.noreply.github.com>
