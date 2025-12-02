From: "Juliette Pluto" <git@jul.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontspector: init at 1.5.1-git
Date: Tue, 02 Dec 2025 23:30:38 +0000
Message-ID: <467304.patch.a548d7697ac6@nixpkgs.nixlore.dev>
In-Reply-To: <467304@nixpkgs.nixlore.dev>
References: <467304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467304/commits/a548d7697ac687acb3594c94366113b52de82975
X-GitHub-Login: jul-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fontspector is a modern font quality assurance tool built on the Rust-based
skrifa library. It performs comprehensive checks on font files to ensure they
meet quality standards and specifications, particularly for Google Fonts.

This package includes patches to make the build work in Nix's sandboxed
environment by vendoring OpenType script and language tag definitions that
would otherwise be downloaded at build time.
---
 .../fontspector-checkapi-src/language_tags.rs |   2 +
 .../fontspector-checkapi-src/script_tags.rs   |   2 +
 .../fo/fontspector/fontspector-offline.patch  | 159 ++++++++++++++++++
 pkgs/by-name/fo/fontspector/package.nix       |  49 ++++++
 4 files changed, 212 insertions(+)
 create mode 100644 pkgs/by-name/fo/fontspector/fontspector-checkapi-src/language_tags.rs
 create mode 100644 pkgs/by-name/fo/fontspector/fontspector-checkapi-src/script_tags.rs
 create mode 100644 pkgs/by-name/fo/fontspector/fontspector-offline.patch
 create mode 100644 pkgs/by-name/fo/fontspector/package.nix

diff --git a/pkgs/by-name/fo/fontspector/fontspector-checkapi-src/language_tags.rs b/pkgs/by-name/fo/fontspector/fontspector-checkapi-src/language_tags.rs
new file mode 100644
index 000000000000..e73cc2676c34
--- /dev/null
+++ b/pkgs/by-name/fo/fontspector/fontspector-checkapi-src/language_tags.rs
@@ -0,0 +1,2 @@
+/// Valid OpenType language names
+pub const VALID_LANG_TAGS: [&str; 680] = [ "AAQ ", "ABA ", "ABK ", "ACH ", "ACR ", "ACY ", "ADY ", "AFK ", "AFR ", "AGW ", "AIO ", "AKA ", "AKB ", "ALS ", "ALT ", "AMH ", "ANG ", "APPH", "ARA ", "ARG ", "ARI ", "ARK ", "ASM ", "AST ", "ATH ", "ATS ", "AVN ", "AVR ", "AWA ", "AYM ", "AZB ", "AZE ", "BAD ", "BAD0", "BAG ", "BAL ", "BAN ", "BAR ", "BAU ", "BBC ", "BBR ", "BCH ", "BCR ", "BDC ", "BDY ", "BEL ", "BEM ", "BEN ", "BGC ", "BGQ ", "BGR ", "BHI ", "BHO ", "BIK ", "BIL ", "BIS ", "BJJ ", "BKF ", "BLI ", "BLK ", "BLN ", "BLT ", "BMB ", "BML ", "BOS ", "BPY ", "BRE ", "BRH ", "BRI ", "BRM ", "BRX ", "BSH ", "BSK ", "BTD ", "BTI ", "BTK ", "BTM ", "BTS ", "BTX ", "BTZ ", "BUG ", "BYV ", "CAK ", "CAT ", "CAY ", "CBG ", "CBK ", "CCHN", "CEB ", "CGG ", "CHA ", "CHE ", "CHG ", "CHH ", "CHI ", "CHK ", "CHK0", "CHO ", "CHP ", "CHR ", "CHU ", "CHY ", "CJA ", "CJM ", "CMI ", "CMR ", "COO ", "COP ", "COR ", "COS ", "CPP ", "CRE ", "CRR ", "CRT ", "CSB ", "CSL ", "CSY ", "CTG ", "CTO ", "CTT ", "CUK ", "DAG ", "DAN ", "DAR ", "DAX ", "DCR ", "DEU ", "DGO ", "DGR ", "DHG ", "DHV ", "DIQ ", "DIV ", "DJR ", "DJR0", "DNG ", "DNJ ", "DNK ", "DRI ", "DUJ ", "DUN ", "DZN ", "EBI ", "ECR ", "EDO ", "EFI ", "ELL ", "EMK ", "EMP ", "ENG ", "ERZ ", "ESP ", "ESU ", "ETI ", "EUQ ", "EVK ", "EVN ", "EWE ", "FAN ", "FAN0", "FAR ", "FAT ", "FIN ", "FJI ", "FLE ", "FMP ", "FNE ", "FON ", "FOS ", "FRA ", "FRC ", "FRI ", "FRL ", "FRP ", "FTA ", "FUL ", "FUV ", "GAD ", "GAE ", "GAG ", "GAL ", "GAR ", "GAW ", "GEZ ", "GIH ", "GIL ", "GIL0", "GKP ", "GLK ", "GMZ ", "GNN ", "GOG ", "GON ", "GRN ", "GRO ", "GUA ", "GUC ", "GUF ", "GUJ ", "GUZ ", "HAI ", "HAI0", "HAL ", "HAR ", "HAU ", "HAW ", "HAY ", "HAZ ", "HBN ", "HEI ", "HER ", "HIL ", "HIN ", "HMA ", "HMD ", "HMN ", "HMO ", "HMZ ", "HND ", "HO  ", "HRI ", "HRV ", "HUN ", "HUR ", "HYE ", "HYE0", "IBA ", "IBB ", "IBO ", "IDO ", "IJO ", "ILE ", "ILO ", "INA ", "IND ", "ING ", "INU ", "INUK", "IPK ", "IPPH", "IRI ", "IRT ", "IRU ", "ISL ", "ISM ", "ITA ", "IWR ", "JAM ", "JAN ", "JAV ", "JBO ", "JCT ", "JDT ", "JII ", "JUD ", "JUL ", "KAB ", "KAB0", "KAC ", "KAL ", "KAN ", "KAR ", "KAT ", "KAW ", "KAZ ", "KBC ", "KDE ", "KEA ", "KEB ", "KEK ", "KGE ", "KGF ", "KHA ", "KHK ", "KHM ", "KHS ", "KHT ", "KHV ", "KHW ", "KIK ", "KIR ", "KIS ", "KIU ", "KJD ", "KJJ ", "KJP ", "KJZ ", "KKN ", "KLM ", "KMB ", "KMG ", "KMN ", "KMO ", "KMS ", "KMZ ", "KNR ", "KOD ", "KOH ", "KOK ", "KOM ", "KON ", "KON0", "KOP ", "KOR ", "KOS ", "KOZ ", "KPL ", "KRI ", "KRK ", "KRL ", "KRM ", "KRN ", "KRT ", "KSH ", "KSH0", "KSI ", "KSM ", "KSU ", "KSW ", "KUA ", "KUI ", "KUL ", "KUM ", "KUR ", "KUU ", "KUY ", "KVQ ", "KWK ", "KYK ", "KYU ", "LAD ", "LAH ", "LAK ", "LAM ", "LAO ", "LAT ", "LAZ ", "LCR ", "LDK ", "LEF ", "LEZ ", "LIJ ", "LIM ", "LIN ", "LIS ", "LIV ", "LJP ", "LKI ", "LMA ", "LMB ", "LMO ", "LMW ", "LOM ", "LPO ", "LRC ", "LSB ", "LSM ", "LTH ", "LTZ ", "LUA ", "LUB ", "LUG ", "LUH ", "LUO ", "LUT ", "LVI ", "MAD ", "MAG ", "MAH ", "MAJ ", "MAK ", "MAL ", "MAM ", "MAN ", "MAP ", "MAR ", "MAW ", "MBN ", "MBO ", "MCH ", "MCR ", "MDE ", "MDR ", "MEN ", "MER ", "MEV ", "MFA ", "MFE ", "MIN ", "MIZ ", "MKD ", "MKR ", "MKW ", "MLE ", "MLG ", "MLN ", "MLR ", "MLY ", "MND ", "MNG ", "MNI ", "MNK ", "MNX ", "MOH ", "MOK ", "MOL ", "MON ", "MONT", "MOR ", "MOS ", "MRI ", "MTH ", "MTS ", "MUN ", "MUS ", "MWL ", "MWW ", "MYN ", "MZN ", "NAG ", "NAH ", "NAN ", "NAP ", "NAS ", "NAU ", "NAV ", "NCR ", "NDB ", "NDC ", "NDG ", "NDS ", "NEP ", "NEW ", "NGA ", "NGR ", "NHC ", "NIS ", "NIU ", "NKL ", "NKO ", "NLD ", "NOE ", "NOG ", "NOP ", "NOR ", "NOV ", "NSM ", "NSO ", "NTA ", "NTO ", "NUK ", "NYM ", "NYN ", "NZA ", "OCI ", "OCR ", "OJB ", "ONE ", "ONO ", "ORI ", "ORO ", "OSS ", "PAA ", "PAG ", "PAL ", "PAM ", "PAN ", "PAP ", "PAP0", "PAS ", "PAU ", "PCC ", "PCD ", "PDC ", "PGR ", "PHK ", "PIH ", "PIL ", "PLG ", "PLG0", "PLK ", "PMS ", "PNB ", "POH ", "PON ", "PRO ", "PTG ", "PWO ", "QIN ", "QUC ", "QUH ", "QUZ ", "QVI ", "QWH ", "RAJ ", "RAR ", "RBU ", "RCR ", "REJ ", "RIA ", "RHG ", "RIF ", "RIT ", "RKW ", "RMS ", "RMY ", "ROM ", "ROY ", "RSY ", "RTM ", "RUA ", "RUN ", "RUP ", "RUS ", "SAD ", "SAN ", "SAS ", "SAT ", "SAY ", "SCN ", "SCO ", "SCS ", "SEE ", "SEK ", "SEL ", "SFM ", "SGA ", "SGO ", "SGS ", "SHI ", "SHN ", "SIB ", "SID ", "SIG ", "SJA ", "SJE ", "SJU ", "SKS ", "SKY ", "SLA ", "SLV ", "SML ", "SMO ", "SNA ", "SNA0", "SND ", "SNH ", "SNK ", "SOG ", "SOP ", "SOT ", "SQI ", "SRB ", "SRD ", "SRK ", "SRR ", "SSL ", "SSM ", "STR ", "STQ ", "SUK ", "SUN ", "SUR ", "SVA ", "SVE ", "SWA ", "SWK ", "SWZ ", "SXT ", "SXU ", "SYL ", "SYR ", "SYRE", "SYRJ", "SYRN", "SZL ", "TAB ", "TAJ ", "TAM ", "TAQ ", "TAT ", "TBV ", "TCR ", "TDC ", "TDD ", "TEL ", "TET ", "TGL ", "TGN ", "TGR ", "TGY ", "THA ", "THT ", "THP ", "THV ", "THZ ", "TIB ", "TIV ", "TJL ", "TKM ", "TLI ", "TMH ", "TLY ", "TMN ", "TNA ", "TNE ", "TNG ", "TOD ", "TOD0", "TPI ", "TRK ", "TSG ", "TSJ ", "TTQ ", "TUA ", "TUL ", "TUM ", "TUS ", "TUV ", "TVL ", "TWI ", "TYZ ", "TZM ", "TZO ", "UDI ", "UDM ", "UKR ", "UMB ", "UPPH", "URD ", "USB ", "UYG ", "UZB ", "VEC ", "VEN ", "VIT ", "VOL ", "VRO ", "WA  ", "WAG ", "WAR ", "WBL ", "WCI ", "WCR ", "WDT ", "WEL ", "WLF ", "WLN ", "WTM ", "WYN ", "XBD ", "XHS ", "XJB ", "XKF ", "XOG ", "XPE ", "XUB ", "XUJ ", "YAK ", "YAO ", "YAP ", "YBA ", "YCR ", "YGP ", "YIC ", "YIM ", "YNA ", "YUF ", "YWQ ", "ZEA ", "ZGH ", "ZHA ", "ZHH ", "ZHP ", "ZHS ", "ZHT ", "ZHTM", "ZND ", "ZUL ", "ZZA " ];
diff --git a/pkgs/by-name/fo/fontspector/fontspector-checkapi-src/script_tags.rs b/pkgs/by-name/fo/fontspector/fontspector-checkapi-src/script_tags.rs
new file mode 100644
index 000000000000..ed013324e5ab
--- /dev/null
+++ b/pkgs/by-name/fo/fontspector/fontspector-checkapi-src/script_tags.rs
@@ -0,0 +1,2 @@
+/// Valid OpenType script names
+pub const VALID_SCRIPT_TAGS: [&str; 187] = [ "adlm", "ahom", "hluw", "arab", "armn", "avst", "bali", "bamu", "bass", "batk", "beng", "bng2", "berf", "bhks", "bopo", "brah", "brai", "bugi", "buhd", "byzm", "cans", "cari", "aghb", "cakm", "cham", "cher", "chrs", "hani", "copt", "cprt", "cpmn", "cyrl", "DFLT", "dsrt", "deva", "dev2", "diak", "dogr", "dupl", "egyp", "elba", "elym", "ethi", "gara", "geor", "glag", "goth", "gran", "grek", "gujr", "gjr2", "gong", "guru", "gur2", "gukh", "hang", "jamo", "rohg", "hano", "hatr", "hebr", "kana", "armi", "phli", "prti", "java", "kthi", "knda", "knd2", "kana", "kawi", "kali", "khar", "kits", "khmr", "khoj", "sind", "krai", "lao ", "latn", "lepc", "limb", "lina", "linb", "lisu", "lyci", "lydi", "mahj", "maka", "mlym", "mlm2", "mand", "mani", "marc", "gonm", "math", "medf", "mtei", "mend", "merc", "mero", "plrd", "modi", "mong", "mroo", "mult", "musc", "mymr", "mym2", "nbat", "nagm", "nand", "newa", "talu", "nko ", "nshu", "hmnp", "orya", "ory2", "ogam", "olck", "onao", "ital", "hung", "narb", "perm", "xpeo", "sogo", "sarb", "orkh", "ougr", "osge", "osma", "hmng", "palm", "pauc", "phag", "phnx", "phlp", "rjng", "runr", "samr", "saur", "shrd", "shaw", "sidd", "sidt", "sgnw", "sinh", "sogd", "sora", "soyo", "xsux", "sund", "sunu", "sylo", "syrc", "tglg", "tagb", "tale", "lana", "tavt", "tayo", "takr", "taml", "tml2", "tnsa", "tang", "telu", "tel2", "thaa", "thai", "tibt", "tfng", "tirh", "todr", "tols", "toto", "tutg", "ugar", "vai ", "vith", "wcho", "wara", "yezi", "yi  ", "zanb" ];
diff --git a/pkgs/by-name/fo/fontspector/fontspector-offline.patch b/pkgs/by-name/fo/fontspector/fontspector-offline.patch
new file mode 100644
index 000000000000..58cdbbdaf0b1
--- /dev/null
+++ b/pkgs/by-name/fo/fontspector/fontspector-offline.patch
@@ -0,0 +1,159 @@
+diff --git a/fontspector-checkapi/build.rs b/fontspector-checkapi/build.rs
+index c64b1b1..db4c267 100644
+--- a/fontspector-checkapi/build.rs
++++ b/fontspector-checkapi/build.rs
+@@ -1,129 +1,11 @@
+-//!  Build script for fetching OpenType script and language tags.
+-//!  This script fetches the tags from the Microsoft documentation,
+-//!  parses the HTML to extract the tags, and writes them to Rust source files.
+-//!  The generated files are then included in the crate for use in the API.
+-use scraper::{Html, Selector};
+-use std::env;
+-use std::fs::File;
+-use std::io::Write;
+-use std::path::PathBuf;
+-use std::sync::LazyLock;
+-
+-#[allow(clippy::unwrap_used)] // it's a constant!
+-static TAG_RE: LazyLock<regex::Regex> =
+-    LazyLock::new(|| regex::Regex::new(r"'([A-Za-z0-9\s]{4})'").unwrap());
+-const SCRIPT_TAGS_URL: &str =
+-    "https://learn.microsoft.com/en-gb/typography/opentype/spec/scripttags";
+-const LANG_TAGS_URL: &str =
+-    "https://learn.microsoft.com/en-gb/typography/opentype/spec/languagetags";
+-
+-fn out_dir_path(name: &str) -> PathBuf {
+-    #[allow(clippy::unwrap_used)]
+-    // we're a build script, if this isn't set something is badly wrong
+-    let out_dir = env::var_os("OUT_DIR").unwrap();
+-    PathBuf::from(out_dir).join(name)
+-}
++//! Build script for fontspector-checkapi.
++//!
++//! The OpenType script and language tags are now vendored in src/
++//! to avoid network access during build (required for Nix sandboxed builds).
+ 
+ fn main() -> Result<(), Box<dyn std::error::Error>> {
+-    // Fetch and parse script tags
+-    let script_response = minreq::get(SCRIPT_TAGS_URL)
+-        .send()
+-        .map_err(|e| format!("Failed to fetch OpenType script tags from {SCRIPT_TAGS_URL}: {e}"))?;
+-    let script_html = Html::parse_document(script_response.as_str()?);
+-    #[allow(clippy::unwrap_used)] // it's a constant!
+-    let table_selector = Selector::parse("table").unwrap();
+-    #[allow(clippy::unwrap_used)] // it's a constant!
+-    let row_selector = Selector::parse("tr").unwrap();
+-    #[allow(clippy::unwrap_used)] // it's a constant!
+-    let column_selector = Selector::parse("td").unwrap();
+-
+-    let mut script_tags = vec![];
+-
+-    if let Some(table) = script_html.select(&table_selector).next() {
+-        for row in table.select(&row_selector) {
+-            let columns: Vec<_> = row.select(&column_selector).collect();
+-            if columns.len() == 3 {
+-                #[allow(clippy::indexing_slicing)] // We just checked the length
+-                let tag_text = columns[1]
+-                    .text()
+-                    .collect::<Vec<_>>()
+-                    .join("")
+-                    .trim()
+-                    .to_string();
+-                let tag = if let Some(captures) = TAG_RE.captures(&tag_text) {
+-                    captures[1].to_string()
+-                } else {
+-                    tag_text.replace("\u{a0}", " ")
+-                };
+-
+-                script_tags.push(tag);
+-            }
+-        }
+-    }
+-    if script_tags.is_empty() {
+-        return Err("No script tags found".into());
+-    }
+-
+-    // Fetch and parse language tags
+-    let lang_response = minreq::get(LANG_TAGS_URL)
+-        .send()
+-        .map_err(|e| format!("Failed to fetch OpenType language tags from {LANG_TAGS_URL}: {e}"))?;
+-    let lang_html = Html::parse_document(lang_response.as_str()?);
+-
+-    let mut language_tags = vec![];
+-
+-    if let Some(table) = lang_html.select(&table_selector).next() {
+-        for row in table.select(&row_selector) {
+-            let columns: Vec<_> = row.select(&column_selector).collect();
+-            if columns.len() == 3 {
+-                #[allow(clippy::indexing_slicing)] // We just checked the length
+-                let tag_text = columns[1]
+-                    .text()
+-                    .collect::<Vec<_>>()
+-                    .join("")
+-                    .trim()
+-                    .to_string();
+-                let tag = if let Some(captures) = TAG_RE.captures(&tag_text) {
+-                    captures[1].to_string()
+-                } else {
+-                    tag_text
+-                };
+-
+-                language_tags.push(tag);
+-            }
+-        }
+-    }
+-    if language_tags.is_empty() {
+-        return Err("No language tags found".into());
+-    }
+-    // Write script tags to file
+-
+-    let mut script_file = File::create(out_dir_path("script_tags.rs"))?;
+-    writeln!(
+-        script_file,
+-        "/// Valid OpenType script names
+-pub const VALID_SCRIPT_TAGS: [&str; {}] = [ {} ];",
+-        script_tags.len(),
+-        script_tags
+-            .iter()
+-            .map(|tag| format!("\"{tag}\""))
+-            .collect::<Vec<_>>()
+-            .join(", "),
+-    )?;
+-
+-    // Write language tags to file
+-    let mut language_file = File::create(out_dir_path("language_tags.rs"))?;
+-    writeln!(
+-        language_file,
+-        "/// Valid OpenType language names
+-pub const VALID_LANG_TAGS: [&str; {}] = [ {} ];",
+-        language_tags.len(),
+-        language_tags
+-            .iter()
+-            .map(|tag| format!("\"{tag}\""))
+-            .collect::<Vec<_>>()
+-            .join(", "),
+-    )?;
+-
++    // Vendored files are included directly in src/constants.rs
++    println!("cargo:rerun-if-changed=src/script_tags.rs");
++    println!("cargo:rerun-if-changed=src/language_tags.rs");
+     Ok(())
+ }
+diff --git a/fontspector-checkapi/src/constants.rs b/fontspector-checkapi/src/constants.rs
+index e225136..d850568 100644
+--- a/fontspector-checkapi/src/constants.rs
++++ b/fontspector-checkapi/src/constants.rs
+@@ -33,9 +33,10 @@ pub const STATIC_STYLE_NAMES: [&str; 18] = [
+     "Black Italic",
+ ];
+ 
+-// Generated by `build.rs` from Microsoft web site
+-include!(concat!(env!("OUT_DIR"), "/script_tags.rs"));
+-include!(concat!(env!("OUT_DIR"), "/language_tags.rs"));
++// Vendored at package time to avoid network access in build.rs.
++// These files were originally generated from Microsoft's OpenType documentation.
++include!("script_tags.rs");
++include!("language_tags.rs");
+ 
+ /// Scripts which go through the Indic shaper
+ pub const INDIC_SCRIPT_TAGS: [&str; 19] = [
diff --git a/pkgs/by-name/fo/fontspector/package.nix b/pkgs/by-name/fo/fontspector/package.nix
new file mode 100644
index 000000000000..99ba14f01939
--- /dev/null
+++ b/pkgs/by-name/fo/fontspector/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, openssl
+, zlib
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "fontspector";
+  version = "1.5.1-git";
+
+  src = fetchFromGitHub {
+    owner = "fonttools";
+    repo = "fontspector";
+    rev = "e4722fef242bc3554263a87e2b67599312e4dc14";
+    hash = "sha256-s3w+uWvi+S0FP7yi6mCSDhCmJsJCTBK9eFm2NSU3SM0=";
+  };
+
+  cargoHash = "sha256-5C/u25SYNAdPjvJ8Lb2s6EBuHR593eYe5Bps5hwiC4s=";
+
+  patches = [ ./fontspector-offline.patch ];
+
+  postPatch = ''
+    cp ${./fontspector-checkapi-src/script_tags.rs} fontspector-checkapi/src/script_tags.rs
+    cp ${./fontspector-checkapi-src/language_tags.rs} fontspector-checkapi/src/language_tags.rs
+  '';
+
+  cargoBuildFlags = [ "-p" "fontspector" ];
+  cargoTestFlags = [ "-p" "fontspector" ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+  ];
+
+  meta = with lib; {
+    description = "Skrifa/Read-Fonts-based font QA tool (successor to fontbakery)";
+    homepage = "https://github.com/fonttools/fontspector";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ]; # Add your maintainer entry
+    mainProgram = "fontspector";
+    platforms = platforms.unix;
+  };
+}
