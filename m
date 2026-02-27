From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/cli: add toCommandLineString and toCommandLineStringGNU functions
Date: Fri, 27 Feb 2026 17:14:06 +0000
Message-ID: <494876.patch.b2113b498e84@nixpkgs.nixlore.dev>
In-Reply-To: <494876@nixpkgs.nixlore.dev>
References: <494876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494876/commits/b2113b498e84a3b3a14557843689daef8c19d7df
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the toCommandLineString and toCommandLineStringGNU functions
complementary to toCommandLineShell and toCommandLineShellGNU,
leveraging the underlying toCommandLine construction without escaping
values:

    lib.cli.toCommandLineStringGNU { } {
      seed = ''"$(( RANDOM % 256 ))"'';
    }

Link: 73e8a483e6ba ("lib/cli: add toCommandLine")
---
 lib/cli.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/lib/cli.nix b/lib/cli.nix
index 37f9e270a313..d8de3c1cfe48 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -166,6 +166,25 @@
   toCommandLineShellGNU =
     options: attrs: lib.escapeShellArgs (lib.cli.toCommandLineGNU options attrs);
 
+  /**
+    Converts the given attributes into a single unescaped and space-separated
+    command-line string.
+
+    This is useful for providing raw shell expressions.
+
+    # Examples
+
+    ::: {.example}
+    ## `lib.cli.toCommandLineStringGNU` usage example
+
+    ```nix
+    lib.cli.toCommandLineStringGNU { } { seed = ''"$(( RANDOM % 256 ))"''; }
+    => "--seed=\"$(( RANDOM % 256 ))\""
+    ```
+    :::
+  */
+  toCommandLineStringGNU = options: attrs: toString (lib.cli.toCommandLineGNU options attrs);
+
   /**
     Converts an attribute set into a list of GNU-style command-line arguments.
 
@@ -251,6 +270,14 @@
   toCommandLineShell =
     optionFormat: attrs: lib.escapeShellArgs (lib.cli.toCommandLine optionFormat attrs);
 
+  /**
+    Converts the given attributes into a single unescaped and space-separated
+    command-line string.
+
+    This is useful for providing raw shell expressions.
+  */
+  toCommandLineString = optionFormat: attrs: toString (lib.cli.toCommandLine optionFormat attrs);
+
   /**
     Converts an attribute set into a list of command-line arguments.
 
@@ -417,8 +444,10 @@
     # See also
 
     - `lib.cli.toCommandLineShell`
+    - `lib.cli.toCommandLineString`
     - `lib.cli.toCommandLineGNU`
     - `lib.cli.toCommandLineShellGNU`
+    - `lib.cli.toCommandLineStringGNU`
   */
   toCommandLine =
     optionFormat: attrs:
