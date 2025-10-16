From: "akar1ngo" <225354111+akar1ngo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] litestream: 0.3.13 -> 0.5.2
Date: Thu, 16 Oct 2025 22:21:49 +0000
Message-ID: <452750.patch.faeab7c3684d@nixpkgs.nixlore.dev>
In-Reply-To: <452750@nixpkgs.nixlore.dev>
References: <452750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452750/commits/faeab7c3684d494575804a6e03adbbdb9619e1e2
X-GitHub-Login: akar1ngo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated checksum of Git repository and vendor folder. The patch is no
longer necessary, hence deleted.
---
 .../li/litestream/fix-cve-2024-41254.patch    | 64 -------------------
 pkgs/by-name/li/litestream/package.nix        |  8 +--
 2 files changed, 3 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/by-name/li/litestream/fix-cve-2024-41254.patch

diff --git a/pkgs/by-name/li/litestream/fix-cve-2024-41254.patch b/pkgs/by-name/li/litestream/fix-cve-2024-41254.patch
deleted file mode 100644
index 8fd06b712a24..000000000000
--- a/pkgs/by-name/li/litestream/fix-cve-2024-41254.patch
+++ /dev/null
@@ -1,64 +0,0 @@
-diff --git a/cmd/litestream/main.go b/cmd/litestream/main.go
-index 1234567..abcdefg 100644
---- a/cmd/litestream/main.go
-+++ b/cmd/litestream/main.go
-@@ -362,6 +362,7 @@ type ReplicaConfig struct {
- 	Host     string `yaml:"host"`
- 	User     string `yaml:"user"`
- 	Password string `yaml:"password"`
- 	KeyPath  string `yaml:"key-path"`
-+	HostKeyPath string `yaml:"host-key-path"`
- 
- 	// Encryption identities and recipients
-@@ -664,6 +665,7 @@ func NewReplicaFromConfig(c *ReplicaConfig, dbc *DBConfig) (_ litestream.Replic
- 	client.Password = password
- 	client.Path = path
- 	client.KeyPath = c.KeyPath
-+	client.HostKeyPath = c.HostKeyPath
- 	return client, nil
- }
- 
-diff --git a/sftp/replica_client.go b/sftp/replica_client.go
-index 30d8fa87..8b651e97 100644
---- a/sftp/replica_client.go
-+++ b/sftp/replica_client.go
-@@ -41,6 +41,7 @@ type ReplicaClient struct {
- 	Password    string
- 	Path        string
- 	KeyPath     string
-+	HostKeyPath string
- 	DialTimeout time.Duration
- }
- 
-@@ -71,14 +72,28 @@ func (c *ReplicaClient) Init(ctx context.Context) (_ *sftp.Client, err error) {
- 
- 	// Build SSH configuration & auth methods
- 	config := &ssh.ClientConfig{
--		User:            c.User,
--		HostKeyCallback: ssh.InsecureIgnoreHostKey(),
--		BannerCallback:  ssh.BannerDisplayStderr(),
-+		User:           c.User,
-+		BannerCallback: ssh.BannerDisplayStderr(),
- 	}
- 	if c.Password != "" {
- 		config.Auth = append(config.Auth, ssh.Password(c.Password))
- 	}
- 
-+	if c.HostKeyPath == "" {
-+		config.HostKeyCallback = ssh.InsecureIgnoreHostKey()
-+	} else {
-+		buf, err := os.ReadFile(c.HostKeyPath)
-+		if err != nil {
-+			return nil, fmt.Errorf("cannot read sftp host key path: %w", err)
-+		}
-+
-+		key, _, _, _, err := ssh.ParseAuthorizedKey(buf)
-+		if err != nil {
-+			return nil, fmt.Errorf("cannot parse sftp host key path: path=%s len=%d err=%w", c.HostKeyPath, len(buf), err)
-+		}
-+		config.HostKeyCallback = ssh.FixedHostKey(key)
-+	}
-+
- 	if c.KeyPath != "" {
- 		buf, err := os.ReadFile(c.KeyPath)
- 		if err != nil {
\ No newline at end of file
diff --git a/pkgs/by-name/li/litestream/package.nix b/pkgs/by-name/li/litestream/package.nix
index f6414af6ef24..599aad76ba31 100644
--- a/pkgs/by-name/li/litestream/package.nix
+++ b/pkgs/by-name/li/litestream/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule rec {
   pname = "litestream";
-  version = "0.3.13";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "benbjohnson";
     repo = "litestream";
     rev = "v${version}";
-    sha256 = "sha256-p858gK+ICKDQ+/LUiBaxF/kfrZzQAXnYMZDFU8kNCJ4=";
+    sha256 = "sha256-u0l95Hkhbga6WLKhxlv+Ce/ImCUkvuOj/zdo9KAMjeE=";
   };
 
   ldflags = [
@@ -21,9 +21,7 @@ buildGoModule rec {
     "-X main.Version=${version}"
   ];
 
-  vendorHash = "sha256-sYIY3Z3VrCqbjEbQtEY7q6Jljg8jMoa2qWEB/IkDjzM=";
-
-  patches = [ ./fix-cve-2024-41254.patch ];
+  vendorHash = "sha256-fVF07uFlntGxNAVJUfwMAYw6Ju5R7ATABdMT++VmqF4=";
 
   passthru.tests = { inherit (nixosTests) litestream; };
 
