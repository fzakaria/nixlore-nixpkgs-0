From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windows11-fonts: init at 10.0.26300.9457
Date: Sun, 15 Nov 2026 14:55:16 +0000
Message-ID: <588621.patch.9e62830bec31@nixpkgs.nixlore.dev>
In-Reply-To: <588621@nixpkgs.nixlore.dev>
References: <588621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588621/commits/9e62830bec315e451f28536672fe44e136bdae46
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fonts from the Windows 11 Enterprise evaluation ISO, split into one
output per language group. Instead of the whole 8.2 GB ISO, the fetcher
downloads only the byte ranges of install.wim that 7z reads to extract
the fonts (16 ranges, about 212 MiB). update.py traces those ranges for
a new ISO and updates ranges.nix, the version and the hash.

Based on Sobte's work in #315274.

Co-authored-by: Sobte <i@sobte.me>
Assisted-by: Claude Code (claude-opus-5-5, claude-fable-5-2)
---
 pkgs/by-name/wi/windows11-fonts/languages.nix | 168 +++++++++++++++
 pkgs/by-name/wi/windows11-fonts/package.nix   | 102 +++++++++
 pkgs/by-name/wi/windows11-fonts/ranges.nix    |  71 +++++++
 pkgs/by-name/wi/windows11-fonts/update.py     | 198 ++++++++++++++++++
 4 files changed, 539 insertions(+)
 create mode 100644 pkgs/by-name/wi/windows11-fonts/languages.nix
 create mode 100644 pkgs/by-name/wi/windows11-fonts/package.nix
 create mode 100644 pkgs/by-name/wi/windows11-fonts/ranges.nix
 create mode 100755 pkgs/by-name/wi/windows11-fonts/update.py

diff --git a/pkgs/by-name/wi/windows11-fonts/languages.nix b/pkgs/by-name/wi/windows11-fonts/languages.nix
new file mode 100644
index 000000000000..e975da0fd54f
--- /dev/null
+++ b/pkgs/by-name/wi/windows11-fonts/languages.nix
@@ -0,0 +1,168 @@
+{
+  default = [
+    "arial.ttf"
+    "arialbd.ttf"
+    "ariali.ttf"
+    "arialbi.ttf" # Arial
+    "ariblk.ttf" # Arial Black
+    "bahnschrift.ttf" # Bahnschrift
+    "calibri.ttf"
+    "calibrib.ttf"
+    "calibrii.ttf"
+    "calibriz.ttf" # Calibri
+    "calibril.ttf"
+    "calibrili.ttf" # Calibri Light
+    "cambria.ttc"
+    "cambriab.ttf"
+    "cambriai.ttf"
+    "cambriaz.ttf" # Cambria
+    "Candara.ttf"
+    "Candarab.ttf"
+    "Candarai.ttf"
+    "Candaraz.ttf" # Candara
+    "Candaral.ttf"
+    "Candarali.ttf" # Candara Light
+    "comic.ttf"
+    "comicbd.ttf"
+    "comici.ttf"
+    "comicz.ttf" # Comic Sans MS
+    "consola.ttf"
+    "consolab.ttf"
+    "consolai.ttf"
+    "consolaz.ttf" # Consolas
+    "constan.ttf"
+    "constanb.ttf"
+    "constani.ttf"
+    "constanz.ttf" # Constantia
+    "corbel.ttf"
+    "corbelb.ttf"
+    "corbeli.ttf"
+    "corbelz.ttf" # Corbel
+    "corbell.ttf"
+    "corbelli.ttf" # Corbel Light
+    "cour.ttf"
+    "courbd.ttf"
+    "couri.ttf"
+    "courbi.ttf" # Courier New
+    "framd.ttf"
+    "framdit.ttf" # Franklin Gothic Medium
+    "Gabriola.ttf" # Gabriola
+    "georgia.ttf"
+    "georgiab.ttf"
+    "georgiai.ttf"
+    "georgiaz.ttf" # Georgia
+    "impact.ttf" # Impact
+    "Inkfree.ttf" # Ink Free
+    "l_10646.ttf" # Lucida Sans Unicode
+    "lucon.ttf" # Lucida Console
+    "marlett.ttf" # Marlett
+    "micross.ttf" # Microsoft Sans Serif
+    "pala.ttf"
+    "palab.ttf"
+    "palai.ttf"
+    "palabi.ttf" # Palatino Linotype
+    "segmdl2.ttf" # Segoe MDL2 Assets
+    "SegoeIcons.ttf" # Segoe Fluent Icons
+    "segoepr.ttf"
+    "segoeprb.ttf" # Segoe Print
+    "segoesc.ttf"
+    "segoescb.ttf" # Segoe Script
+    "segoeui.ttf"
+    "segoeuib.ttf"
+    "segoeuii.ttf"
+    "segoeuiz.ttf" # Segoe UI
+    "segoeuil.ttf"
+    "seguili.ttf" # Segoe UI Light
+    "segoeuisl.ttf"
+    "seguisli.ttf" # Segoe UI Semilight
+    "seguibl.ttf"
+    "seguibli.ttf" # Segoe UI Black
+    "seguiemj.ttf" # Segoe UI Emoji
+    "seguihis.ttf" # Segoe UI Historic
+    "seguisb.ttf"
+    "seguisbi.ttf" # Segoe UI Semibold
+    "seguisym.ttf" # Segoe UI Symbol
+    "SegUIVar.ttf" # Segoe UI Variable
+    "SitkaVF.ttf"
+    "SitkaVF-Italic.ttf" # Sitka
+    "sylfaen.ttf" # Sylfaen
+    "symbol.ttf" # Symbol
+    "tahoma.ttf"
+    "tahomabd.ttf" # Tahoma
+    "times.ttf"
+    "timesbd.ttf"
+    "timesi.ttf"
+    "timesbi.ttf" # Times New Roman
+    "trebuc.ttf"
+    "trebucbd.ttf"
+    "trebucit.ttf"
+    "trebucbi.ttf" # Trebuchet MS
+    "verdana.ttf"
+    "verdanab.ttf"
+    "verdanai.ttf"
+    "verdanaz.ttf" # Verdana
+    "webdings.ttf" # Webdings
+    "wingding.ttf" # Wingdings
+  ];
+
+  japanese = [
+    "msgothic.ttc" # MS Gothic
+    "YuGothR.ttc"
+    "YuGothB.ttc" # Yu Gothic
+    "YuGothM.ttc" # Yu Gothic Medium
+    "YuGothL.ttc" # Yu Gothic Light
+  ];
+
+  korean = [
+    "malgun.ttf"
+    "malgunbd.ttf" # Malgun Gothic
+    "malgunsl.ttf" # Malgun Gothic Semilight
+  ];
+
+  sea = [
+    "javatext.ttf" # Javanese Text
+    "himalaya.ttf" # Microsoft Himalaya
+    "ntailu.ttf"
+    "ntailub.ttf" # Microsoft New Tai Lue
+    "phagspa.ttf"
+    "phagspab.ttf" # Microsoft PhagsPa
+    "taile.ttf"
+    "taileb.ttf" # Microsoft Tai Le
+    "msyi.ttf" # Microsoft Yi Baiti
+    "monbaiti.ttf" # Mongolian Baiti
+    "mmrtext.ttf"
+    "mmrtextb.ttf" # Myanmar Text
+    "Nirmala.ttc" # Nirmala UI
+  ];
+
+  thai = [
+    "LeelawUI.ttf"
+    "LeelaUIb.ttf" # Leelawadee UI
+    "LeelUIsl.ttf" # Leelawadee UI Semilight
+  ];
+
+  zh_cn = [
+    "simsun.ttc" # NSimSun
+    "simsunb.ttf" # SimSun-ExtB
+    "SimsunExtG.ttf" # SimSun-ExtG
+    "msyh.ttc"
+    "msyhbd.ttc" # Microsoft YaHei
+    "msyhl.ttc" # Microsoft YaHei Light
+  ];
+
+  zh_tw = [
+    "msjh.ttc"
+    "msjhbd.ttc" # Microsoft JhengHei
+    "msjhl.ttc" # Microsoft JhengHei Light
+    "mingliub.ttc" # MingLiU_HKSCS-ExtB
+  ];
+
+  other = [
+    "ebrima.ttf"
+    "ebrimabd.ttf" # Ebrima
+    "gadugi.ttf"
+    "gadugib.ttf" # Gadugi
+    "mvboli.ttf" # MV Boli
+    "SansSerifCollection.ttf" # Sans Serif Collection
+  ];
+}
diff --git a/pkgs/by-name/wi/windows11-fonts/package.nix b/pkgs/by-name/wi/windows11-fonts/package.nix
new file mode 100644
index 000000000000..22b01ba8b2ad
--- /dev/null
+++ b/pkgs/by-name/wi/windows11-fonts/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenvNoCC,
+  curl,
+  cacert,
+  p7zip,
+}:
+let
+  languages = import ./languages.nix;
+  inherit (import ./ranges.nix) wimOffset wimSize ranges;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "windows11-fonts";
+  version = "10.0.26300.9457";
+
+  # Fetches only the parts of the Windows 11 Enterprise evaluation ISO's install.wim that
+  # hold the fonts (about 212 MiB of 8.2 GB). ranges.nix is generated by update.py and
+  # depends on where 7z reads, so a p7zip bump can require rerunning it.
+  src = stdenvNoCC.mkDerivation {
+    name = "windows11-fonts-${finalAttrs.version}-src";
+    url = "https://software-static.download.prss.microsoft.com/dbazure/26300.9457.260913-1737.26h2_ge_release_svc_refresh_CLIENTENTERPRISEEVAL_OEMRET_x64FRE_en-us.iso";
+
+    nativeBuildInputs = [
+      curl
+      p7zip
+    ];
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
+    buildCommand = ''
+      truncate -s ${toString wimSize} install.wim
+      ${lib.concatMapStrings (
+        r:
+        let
+          start = lib.elemAt r 0;
+          end = lib.elemAt r 1;
+        in
+        ''
+          curl --location --fail --silent --show-error --retry 5 --cacert ${cacert}/etc/ssl/certs/ca-bundle.crt \
+            --range ${toString (wimOffset + start)}-${toString (wimOffset + end)} "$url" \
+            | dd of=install.wim bs=4M seek=${toString start} oflag=seek_bytes conv=notrunc iflag=fullblock status=none
+        ''
+      ) ranges}
+
+      mkdir -p $out
+      cd $out
+      7z x -y "$OLDPWD/install.wim" -r- \
+        'Windows/Fonts/*.ttf' 'Windows/Fonts/*.ttc' \
+        'Windows/System32/Licenses/neutral/*/*/license.rtf' >/dev/null
+    '';
+
+    outputHashMode = "recursive";
+    outputHashAlgo = "sha256";
+    outputHash = "sha256-2bo1oBY/XKbDEJ6tgO10oNspp1DCYIl8TdK+LJWvjVs=";
+  };
+
+  outputs = [ "out" ] ++ lib.attrNames languages;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  fonts = lib.mapAttrs (_: lib.concatStringsSep " ") languages;
+
+  installPhase = ''
+    runHook preInstall
+
+    for output in "''${!fonts[@]}"; do
+      for font in ''${fonts[$output]}; do
+        install -Dm644 "Windows/Fonts/$font" -t "''${outputs[$output]}/share/fonts/truetype"
+        rm "Windows/Fonts/$font"
+      done
+      install -Dm644 Windows/System32/Licenses/neutral/*/*/license.rtf \
+        -t "''${outputs[$output]}/share/licenses/windows11-fonts"
+      mkdir -p $out/share/fonts/truetype
+      ln -s "''${outputs[$output]}"/share/fonts/truetype/* $out/share/fonts/truetype/
+    done
+    install -Dm644 Windows/System32/Licenses/neutral/*/*/license.rtf -t $out/share/licenses/windows11-fonts
+
+    # A font that languages.nix doesn't list would be dropped silently on an update.
+    if [[ -n "$(ls Windows/Fonts)" ]]; then
+      echo "fonts missing from languages.nix: $(ls Windows/Fonts)" >&2
+      exit 1
+    fi
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.py;
+
+  meta = {
+    description = "TrueType fonts from Microsoft Windows 11";
+    homepage = "https://learn.microsoft.com/typography/fonts/windows_11_font_list";
+    # The evaluation terms in the image's license.rtf, installed to share/licenses
+    license = lib.licenses.mkLicense {
+      shortName = "microsoft-windows";
+      fullName = "Microsoft Software License Terms for Windows";
+      url = "https://www.microsoft.com/useterms";
+      free = false;
+    };
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.kleinbem ];
+  };
+})
diff --git a/pkgs/by-name/wi/windows11-fonts/ranges.nix b/pkgs/by-name/wi/windows11-fonts/ranges.nix
new file mode 100644
index 000000000000..10ce334dae85
--- /dev/null
+++ b/pkgs/by-name/wi/windows11-fonts/ranges.nix
@@ -0,0 +1,71 @@
+# Generated by update.py: the parts of install.wim that hold the fonts.
+{
+  wimOffset = 654456832;
+  wimSize = 7333902541;
+  ranges = [
+    [
+      0
+      16383
+    ]
+    [
+      608403456
+      608452607
+    ]
+    [
+      891469824
+      912211967
+    ]
+    [
+      918183936
+      969981951
+    ]
+    [
+      978833408
+      996802559
+    ]
+    [
+      1010393088
+      1021411327
+    ]
+    [
+      1023463424
+      1029898239
+    ]
+    [
+      1030496256
+      1044791295
+    ]
+    [
+      1181962240
+      1194868735
+    ]
+    [
+      1218211840
+      1234698239
+    ]
+    [
+      1246461952
+      1263304703
+    ]
+    [
+      1265618944
+      1275396095
+    ]
+    [
+      1317769216
+      1329971199
+    ]
+    [
+      1359769600
+      1378205695
+    ]
+    [
+      2924273664
+      2924347391
+    ]
+    [
+      7320576000
+      7333902540
+    ]
+  ];
+}
diff --git a/pkgs/by-name/wi/windows11-fonts/update.py b/pkgs/by-name/wi/windows11-fonts/update.py
new file mode 100755
index 000000000000..25d3bba35239
--- /dev/null
+++ b/pkgs/by-name/wi/windows11-fonts/update.py
@@ -0,0 +1,198 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i python3 -p "python3.withPackages (p: [ p.pycdlib p.mfusepy ])" p7zip
+"""Regenerate ranges.nix and the hash in package.nix for a Windows 11 ISO.
+
+usage: update.py [ISO-URL]   (default: the URL already in package.nix)
+
+Mounts install.wim from the remote ISO with FUSE, fetching only what is read,
+runs the same 7z extraction as the package and records the byte ranges 7z
+reads. Needs a working fusermount3 (on NixOS: /run/wrappers/bin).
+"""
+import errno, http.client, json, os, re, stat, subprocess, sys, tempfile, time
+import urllib.parse
+
+import mfusepy as fuse
+import pycdlib
+
+HERE = os.path.dirname(os.path.abspath(__file__))
+PACKAGE = os.path.join(HERE, "package.nix")
+BLK = 1 << 20  # fetch granularity
+GAP = 1 << 16  # merge recorded ranges closer than this
+PATTERNS = [
+    "Windows/Fonts/*.ttf",
+    "Windows/Fonts/*.ttc",
+    "Windows/System32/Licenses/neutral/*/*/license.rtf",
+]
+
+
+class Remote:
+    """Random access to a URL via HTTP range requests, cached in a sparse file."""
+
+    def __init__(self, url, cache_path):
+        self.u = urllib.parse.urlsplit(url)
+        self.conn = None
+        self.have = set()
+        self.reads = []
+        self.size = int(self._req("HEAD", {})[0].getheader("Content-Length"))
+        with open(cache_path, "wb") as f:
+            f.truncate(self.size)
+        self.cache = open(cache_path, "r+b")
+
+    def _req(self, method, headers):
+        for attempt in range(5):
+            try:
+                if self.conn is None:
+                    self.conn = http.client.HTTPSConnection(self.u.netloc, timeout=60)
+                path = self.u.path + (f"?{self.u.query}" if self.u.query else "")
+                self.conn.request(method, path, headers=headers)
+                r = self.conn.getresponse()
+                return r, r.read()
+            except (OSError, http.client.HTTPException):
+                self.conn = None
+                time.sleep(1 + attempt)
+        sys.exit(f"HTTP {method} failed: {self.u.geturl()}")
+
+    def pread(self, off, n):
+        n = max(0, min(n, self.size - off))
+        if n == 0:
+            return b""
+        self.reads.append((off, n))
+        first, last = off // BLK, (off + n - 1) // BLK
+        for b in range(first, last + 1):
+            if b in self.have:
+                continue
+            start, end = b * BLK, min((b + 1) * BLK, self.size) - 1
+            r, data = self._req("GET", {"Range": f"bytes={start}-{end}"})
+            if r.status != 206 or len(data) != end - start + 1:
+                sys.exit(f"range request failed: HTTP {r.status}")
+            self.cache.seek(start)
+            self.cache.write(data)
+            self.have.add(b)
+        self.cache.seek(off)
+        return self.cache.read(n)
+
+
+class FileObj:
+    """Seekable file object over Remote, for pycdlib."""
+
+    def __init__(self, r):
+        self.r, self.pos = r, 0
+
+    def seek(self, off, whence=0):
+        self.pos = [off, self.pos + off, self.r.size + off][whence]
+        return self.pos
+
+    def tell(self):
+        return self.pos
+
+    def read(self, n=-1):
+        d = self.r.pread(self.pos, self.r.size - self.pos if n < 0 else n)
+        self.pos += len(d)
+        return d
+
+
+class WimFS(fuse.Operations):
+    use_ns = True
+
+    def __init__(self, r, off, size):
+        self.r, self.off, self.size = r, off, size
+
+    def getattr(self, path, fh=None):
+        if path == "/":
+            return dict(st_mode=stat.S_IFDIR | 0o755, st_nlink=2)
+        if path == "/install.wim":
+            return dict(st_mode=stat.S_IFREG | 0o444, st_nlink=1, st_size=self.size)
+        raise fuse.FuseOSError(errno.ENOENT)
+
+    def readdir(self, path, fh):
+        return [".", "..", "install.wim"]
+
+    def read(self, path, size, offset, fh):
+        return self.r.pread(self.off + offset, max(0, min(size, self.size - offset)))
+
+
+def trace(url, tmp):
+    """Return (wim offset, wim size, ranges relative to the WIM, extracted dir)."""
+    r = Remote(url, os.path.join(tmp, "iso.sparse"))
+    iso = pycdlib.PyCdlib()
+    iso.open_fp(FileObj(r))
+    with iso.open_file_from_iso(udf_path="/sources/install.wim") as f:
+        # Windows ISOs store install.wim contiguously; the magic check catches it if not.
+        wim_off, wim_size = f._startpos, f._length
+    if r.pread(wim_off, 8) != b"MSWIM\0\0\0":
+        sys.exit("install.wim is not where pycdlib says it is")
+
+    mnt, out, log = (os.path.join(tmp, d) for d in ("mnt", "out", "reads.json"))
+    os.mkdir(mnt)
+    os.mkdir(out)
+    r.reads.clear()
+    pid = os.fork()
+    if pid == 0:  # child: serve the WIM until unmounted, then hand over the reads
+        try:
+            fuse.FUSE(WimFS(r, wim_off, wim_size), mnt, foreground=True, ro=True, nothreads=True)
+        finally:
+            with open(log, "w") as f:
+                json.dump(r.reads, f)
+            os._exit(0)
+    try:
+        for _ in range(100):
+            if os.path.exists(os.path.join(mnt, "install.wim")):
+                break
+            time.sleep(0.1)
+        else:
+            sys.exit("FUSE mount did not come up")
+        subprocess.run(
+            ["7z", "x", "-y", os.path.join(mnt, "install.wim"), "-r-", *PATTERNS],
+            cwd=out, check=True, stdout=subprocess.DEVNULL,
+        )
+    finally:
+        subprocess.run(["fusermount3", "-u", mnt], check=False)
+        os.waitpid(pid, 0)
+
+    ranges = []
+    for off, n in sorted(json.load(open(log))):
+        off -= wim_off
+        if ranges and off - ranges[-1][1] <= GAP:
+            ranges[-1][1] = max(ranges[-1][1], off + n)
+        else:
+            ranges.append([off, off + n])
+    return wim_off, wim_size, ranges, out
+
+
+def main():
+    src = open(PACKAGE).read()
+    url = sys.argv[1] if len(sys.argv) > 1 else re.search(r'url = "([^"]+)";', src)[1]
+    build = re.search(r"/(\d+\.\d+)\.\d+-\d+\.[^/]*\.iso$", url)
+    if not build:
+        sys.exit(f"cannot read the build number from {url}")
+    version = f"10.0.{build[1]}"
+
+    with tempfile.TemporaryDirectory() as tmp:
+        wim_off, wim_size, ranges, out = trace(url, tmp)
+        fonts = os.listdir(os.path.join(out, "Windows", "Fonts"))
+        if len(fonts) < 100:
+            sys.exit(f"only {len(fonts)} fonts extracted, refusing to update")
+        out_hash = subprocess.run(
+            ["nix", "--extra-experimental-features", "nix-command", "hash", "path", out],
+            check=True, capture_output=True, text=True,
+        ).stdout.strip()
+
+    with open(os.path.join(HERE, "ranges.nix"), "w") as f:
+        f.write("# Generated by update.py: the parts of install.wim that hold the fonts.\n{\n")
+        f.write(f"  wimOffset = {wim_off};\n  wimSize = {wim_size};\n  ranges = [\n")
+        # nixfmt style, so an update leaves no formatting diff
+        f.writelines(f"    [\n      {a}\n      {b - 1}\n    ]\n" for a, b in ranges)
+        f.write("  ];\n}\n")
+
+    src = re.sub(r'version = "[^"]+";', f'version = "{version}";', src, count=1)
+    src = re.sub(r'url = "[^"]+";', f'url = "{url}";', src, count=1)
+    src = re.sub(r'"sha256-[A-Za-z0-9+/]+=*"', f'"{out_hash}"', src, count=1)
+    with open(PACKAGE, "w") as f:
+        f.write(src)
+
+    size = sum(b - a for a, b in ranges)
+    print(f"{version}: {len(fonts)} fonts, {len(ranges)} ranges, {size / 2**20:.0f} MiB")
+
+
+if __name__ == "__main__":
+    main()
