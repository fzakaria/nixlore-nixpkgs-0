From: "dephiros" <dephiros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kakoune: fix emoji display on darwin
Date: Mon, 05 Jan 2026 14:06:43 +0000
Message-ID: <477162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477162
X-GitHub-Login: dephiros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Fix emoji display corruption on macOS by bundling [termux/wcwidth](https://github.com/termux/wcwidth) (Unicode 15) on Darwin.

macOS libc has outdated Unicode tables (pre-2017) causing:
- `wcwidth()` to return -1 for modern emoji (should return 2)
- `iswprint()` to return false for newer emoji (should return true)

This results in emoji being replaced with `�` or causing display corruption.

## Implementation

- Patch `unicode.hh` and `highlighters.cc` to use `kak_wcwidth`/`kak_iswprint` macros
- On Darwin: these resolve to bundled termux/wcwidth (`mk_wcwidth`) and a musl-style `iswprint`
- On other platforms: these resolve to system `wcwidth`/`iswprint` (no change)
- The wcwidth.o object file is compiled separately with `-Dwcwidth=mk_wcwidth` to avoid symbol collision, then linked into the final binary

## Why not upstream?

The kakoune maintainer has [declined to bundle a Unicode database](https://github.com/mawww/kakoune/issues/3059#issuecomment-632669848), preferring to rely on system libc. This fix is Darwin-specific and doesn't affect other platforms.

## Things to know

- Adds ~40KB to binary size (Unicode tables)
- Unicode 15 tables are baked in at compile time - if Apple updates their libc, kakoune will still use bundled version on Darwin (consistent behavior across macOS versions)
- If termux/wcwidth updates to newer Unicode, the commit hash needs bumping

## Testing

Built and tested on aarch64-darwin (macOS Sequoia). Emoji display works correctly.

### before
https://github.com/user-attachments/assets/dcda5133-cd07-45bd-9d61-8cfff46e453d

### after
https://github.com/user-attachments/assets/d73ac37b-0d35-4707-92e6-ca6d3662941d

### emoji tested
```
define-command -override emoji -docstring "Insert emoji list for testing" %{
    execute-keys 'i🎃 🎄 😁 😊 😎 😚 😏 😇 🤠 🥳 🤓 💩 👏 🤜 🤟 🤘 👌 🖕 🧠 👀 🏆 🥁 🎷 🎺 🎸 🎻 🎲 🚲 🚀 🛸 💰 🎊 🎉 🧨 💣 🔪 🧻 🧼 💡 🧲 🧪 🔎 🧸 💗 💖 💝 🧡 💛 💚 💙 💜 🔆 ✅ 🔱 📛 ♻️ 🎵 🎶 💬 💭 🍏 🍎 🍐 🍊 🍋 🍌 🍉 🍇 🍓 🍈 🍒 🍑 🍍 🥭 🥥 🥝 🍅 🍆 🥑 🥦 🥒 🥬 🌶 🌽 🥕 🥔 🍠 🥐 🍞 🥖 🥨 🥯 🧀 🥚 🍳 🥞 🥓 🥩 🍗 🍖 🌭 🍔 🍟 🍕 🥪 🥙 🌮 🌯 🥗 🥘 🥫 🍝 🍜 🍲 🍛 🍣 🍱 🥟 🍤 🍙 🍚 🍘 🍥 🥮 🥠 🍢 🍡 🍧 🍨 🍦 🥧 🍰 🎂 🍮 🍭 🍬 🍫 🍿 🧂 🍩 🍪 🌰 🥜 ☕ 🍵 🥤 🍶 🍺 🥃 🥄 🍴 🥣 🥢 🐶 🐱 🐭 🐹 🐰 🦊 🦝 🐻 🐼 🦘 🦡 🐨 🐯 🦁 🐮 🐷 🐽 🐸 🐵 🙈 🙉 🙊 🐒 🐔 🐧 🐦 🐤 🐣 🐥 🦆 🦢 🦅 🦉 🦚 🦜 🦇 🐺 🐗 🐴 🦄 🐝 🐛 🦋 🐌 🐚 🐞 🐜 🦗 🕷 🕸 🦂 🦟 🐢 🐍 🦎 🦖 🦕 🐙 🦑 🦐 🦀 🐡 🐠 🐟 🐬 🐳 🐋 🦈 🐊 🐅 🐆 🦓 🦍 🐘 🦏 🦛 🐪 🐫 🦙 🦒 🐃 🐂 🐄 🐎 🐖 🐏 🐑 🐐 🦌 🐕 🐩 🐈 🐓 🦃 🕊 🐇 🐁 🐀 🐿 🦔 🐾 🐉 🐲 🌵 🎄 🌲 🌳 🌴 🌱 🌿 ☘ 🍀 🎍 🎋 🍃 🍂 🍁 🍄 🌾 💐 🌷 🌹 🥀 🌺 🌸 🌼 🌻 🌞 🌝 🌛 🌜 🌚 🌕 🌖 🌗 🌘 🌑 🌒 🌓 🌔 🌙 🌎 🌍 🌏 💫 ⭐ 🌟 ✨ ⚡ ☄ 💥 🔥 🌈 ☀ ⛅ ☁ ❄ ☃ ⛄ 💨 💧 💦 🌊<esc>'
}
```
Fixes: https://github.com/mawww/kakoune/issues/3059
Fixes: https://github.com/mawww/kakoune/issues/4257

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477162
base-commit: b2214a4631f93c25f056685441dc56eb32501659
