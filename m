From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqldiagram: init
Date: Thu, 13 Nov 2025 15:42:03 +0000
Message-ID: <461270.r3460419437@nixpkgs.nixlore.dev>
In-Reply-To: <461270@nixpkgs.nixlore.dev>
References: <461270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461270#pullrequestreview-3460419437
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for contributing to nixpkgs.

Please remove the punctuation from the commit titles
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

Also please adjust the version to match https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

I'm afraid I don't think this package meets the requirements.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

---

> Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.

\+

> Is the software actively maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.

Upstream hasn't changed in 2y & there's no tags/releases

---

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. 

The tool looks interesting & has a decent amount of stars, however there haven't been any issues or PRs raised since the project's creation

---

> Any package that immediately would need to be tagged with meta.knownVulnerabilities is unlikely to be fit for nixpkgs.

\+

> Any package depending on a known-vulnerable library should be considered carefully.

As mentioned there are reachable and unreachable vulns, see scan below:

```
λ govulncheck ./...
=== Symbol Results ===

Vulnerability #1: GO-2025-4007
    Quadratic complexity when checking name constraints in crypto/x509
  More info: https://pkg.go.dev/vuln/GO-2025-4007
  Standard library
    Found in: crypto/x509@go1.25.2
    Fixed in: crypto/x509@go1.25.3
    Example traces found:
      #1: internal/mysql/parser.go:5:2: mysql.init calls ast.init, which eventually calls x509.CertPool.AppendCertsFromPEM
      #2: main.go:11:25: sqldiagram.main calls cli.App.Run, which eventually calls x509.Certificate.Verify
      #3: internal/mysql/parser.go:5:2: mysql.init calls ast.init, which eventually calls x509.ParseCertificate

Vulnerability #2: GO-2025-3595
    Incorrect Neutralization of Input During Web Page Generation in x/net in
    golang.org/x/net
  More info: https://pkg.go.dev/vuln/GO-2025-3595
  Module: golang.org/x/net
    Found in: golang.org/x/net@v0.8.0
    Fixed in: golang.org/x/net@v0.38.0
    Example traces found:
      #1: internal/cmd/0-render.go:40:27: cmd.stylizeSvg calls dom.FastParse, which calls html.Parse

Vulnerability #3: GO-2024-3333
    Non-linear parsing of case-insensitive content in golang.org/x/net/html
  More info: https://pkg.go.dev/vuln/GO-2024-3333
  Module: golang.org/x/net
    Found in: golang.org/x/net@v0.8.0
    Fixed in: golang.org/x/net@v0.33.0
    Example traces found:
      #1: internal/cmd/0-render.go:40:27: cmd.stylizeSvg calls dom.FastParse, which calls html.Parse

Vulnerability #4: GO-2024-3284
    PingCAP TiDB nil pointer dereference in github.com/pingcap/tidb
  More info: https://pkg.go.dev/vuln/GO-2024-3284
  Module: github.com/pingcap/tidb
    Found in: github.com/pingcap/tidb@v1.1.0-beta.0.20230419104120-29116c0256c5
    Fixed in: N/A
    Example traces found:
      #1: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls cgroup.GetMemoryLimit
      #2: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls cgroup.GetMemoryUsage
      #3: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls cgroup.InContainer
      #4: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls cgroup.init
      #5: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls collate.init
      #6: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls config.init
      #7: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls config.init
      #8: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls dbterror.ErrClass.NewStd
      #9: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls dbterror.init
      #10: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls disk.init
      #11: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls errno.init
      #12: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls execdetails.init
      #13: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls hack.Slice
      #14: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls hack.String
      #15: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which calls hack.init
      #16: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls kvcache.NewSimpleLRUCache
      #17: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls kvcache.init
      #18: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.NewFileLogConfig
      #19: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.init
      #20: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddArray
      #21: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddBinary
      #22: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddBool
      #23: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddByteString
      #24: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddComplex128
      #25: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddComplex64
      #26: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddDuration
      #27: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddFloat32
      #28: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddFloat64
      #29: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddInt16
      #30: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddInt32
      #31: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddInt64
      #32: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddInt8
      #33: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddObject
      #34: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddReflected
      #35: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddString
      #36: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddTime
      #37: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddUint16
      #38: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddUint32
      #39: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddUint64
      #40: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddUint8
      #41: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.AddUintptr
      #42: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.EncodeEntry
      #43: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls logutil.slowLogEncoder.OpenNamespace
      #44: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls mathutil.Min[uint64]
      #45: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls mathutil.StrLenOfInt64Fast
      #46: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls mathutil.StrLenOfUint64Fast
      #47: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls mathutil.init
      #48: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls memory.NewTracker
      #49: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls memory.init
      #50: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls metrics.init
      #51: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls parser.init
      #52: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls parser_driver.ParamMarkerExpr.Accept
      #53: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls parser_driver.ValueExpr.Accept
      #54: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls parser_driver.ValueExpr.GetProjectionOffset
      #55: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls parser_driver.ValueExpr.SetProjectionOffset
      #56: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init
      #57: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls parser_driver.init#1
      #58: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls parser_driver.init#1
      #59: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls parser_driver.init#1
      #60: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls parser_driver.newParamMarkerExpr
      #61: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls parser_driver.newValueExpr
      #62: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls resourcegrouptag.init
      #63: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls rowindexcodec.init
      #64: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls size.init
      #65: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls state.init
      #66: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls stmtctx.init
      #67: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls stmtstats.init
      #68: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls stringutil.init
      #69: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls tikvutil.init
      #70: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls tracing.init
      #71: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls types.BinaryJSON.String
      #72: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls types.BinaryLiteral.String
      #73: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls types.BitLiteral.ToString
      #74: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls types.CoreTime.String
      #75: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls types.Datum.GetString
      #76: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls types.Datum.GetValue
      #77: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls types.Datum.SetValue
      #78: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls types.Datum.String
      #79: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls types.DefaultTypeForValue
      #80: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls types.Duration.String
      #81: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls types.Enum.String
      #82: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls types.HexLiteral.ToString
      #83: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls types.MyDecimal.FromString
      #84: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls types.MyDecimal.String
      #85: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls types.NewBitLiteral
      #86: internal/cmd/mysql.go:132:28: cmd.parseMySqlFile calls parser.Parser.Parse, which eventually calls types.NewHexLiteral
      #87: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls types.Set.String
      #88: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls types.Time.String
      #89: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which calls types.init
      #90: internal/cmd/mysql.go:12:2: cmd.init calls parser_driver.init, which eventually calls versioninfo.init

Vulnerability #5: GO-2024-2687
    HTTP/2 CONTINUATION flood in net/http
  More info: https://pkg.go.dev/vuln/GO-2024-2687
  Module: golang.org/x/net
    Found in: golang.org/x/net@v0.8.0
    Fixed in: golang.org/x/net@v0.23.0
    Example traces found:
      #1: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls http2.ErrCode.String
      #2: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls http2.FrameType.String
      #3: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls http2.Setting.String
      #4: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls http2.SettingID.String
      #5: main.go:11:25: sqldiagram.main calls cli.App.Run, which eventually calls http2.chunkWriter.Write
      #6: main.go:11:25: sqldiagram.main calls cli.App.Run, which eventually calls http2.duplicatePseudoHeaderError.Error
      #7: main.go:11:25: sqldiagram.main calls cli.App.Run, which eventually calls http2.headerFieldNameError.Error
      #8: main.go:11:25: sqldiagram.main calls cli.App.Run, which eventually calls http2.headerFieldValueError.Error
      #9: main.go:11:25: sqldiagram.main calls cli.App.Run, which eventually calls http2.pseudoHeaderError.Error
      #10: internal/cmd/0-flags.go:3:8: cmd.init calls cli.init, which eventually calls http2.writeData.String

Vulnerability #6: GO-2023-1988
    Improper rendering of text nodes in golang.org/x/net/html
  More info: https://pkg.go.dev/vuln/GO-2023-1988
  Module: golang.org/x/net
    Found in: golang.org/x/net@v0.8.0
    Fixed in: golang.org/x/net@v0.13.0
    Example traces found:
      #1: internal/cmd/0-render.go:85:25: cmd.stylizeSvg calls dom.OuterHTML, which calls html.Render

Your code is affected by 6 vulnerabilities from 2 modules and the Go standard library.
This scan also found 3 vulnerabilities in packages you import and 8
vulnerabilities in modules you require, but your code doesn't appear to call
these vulnerabilities.
Use '-show verbose' for more details.
```

---

If the package is updated we can reconsider
