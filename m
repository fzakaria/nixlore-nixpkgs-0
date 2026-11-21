From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitea: security issues < 28.3.0
Date: Sat, 21 Nov 2026 11:51:31 +0000
Message-ID: <591253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591253
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3576)

## [CVE-2026-119533](https://tracker.security.nixos.org/suggestions/by-id/64808) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119533))

**Gitea private pull request disclosure on project boards**
Repository and organization project boards listed the pull requests that reference each issue on the board without checking whether the viewer can read them. When a private pull request mentions an issue on a board the viewer can open, the board revealed the private repository's path and the pull request's number, title and state, to anonymous visitors in the case of a public board. The pull request body, diff and files were not exposed. Boards now skip linked pull requests in repositories where the viewer cannot read pull requests.

### References

- [GitHub Security Advisory GHSA-c45m-jm46-mwxg](https://github.com/go-gitea/gitea/security/advisories/GHSA-c45m-jm46-mwxg) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #40016](https://github.com/go-gitea/gitea/pull/40016) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #40134](https://github.com/go-gitea/gitea/pull/40134) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-120263](https://tracker.security.nixos.org/suggestions/by-id/64727) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120263))

**Gitea OAuth2 account auto-linking takeover through the sign-up form**
When `[oauth2_client].ACCOUNT_LINKING` is set to `auto` (not the default) and registration is enabled, the link-account sign-up form looked up the existing account to link by the user name or email submitted in the form instead of the identity asserted by the OAuth2 provider. An attacker with an account on a configured OAuth2 provider could submit another user's name, link their external identity to that Gitea account and be signed in as it without its password, including as an administrator. The link persisted for later sign-ins. Automatic linking now only happens when the existing account matches the provider's email or provider-derived user name; otherwise the account password is required.

### References

- [GitHub Security Advisory GHSA-8p3x-w464-4g6v](https://github.com/go-gitea/gitea/security/advisories/GHSA-8p3x-w464-4g6v) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #40121](https://github.com/go-gitea/gitea/pull/40121) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #40137](https://github.com/go-gitea/gitea/pull/40137) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-114199](https://tracker.security.nixos.org/suggestions/by-id/64774) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114199))

**Gitea contribution heatmap private activity disclosure to public-only tokens**
`GET /api/v1/users/{username}/heatmap` computed the contribution heatmap with the repository access of the token owner and ignored the public-only restriction of the access token, unlike the activity feed endpoints. A holder of a user's public-only token could read contribution counts and their 15-minute time buckets that stem from that user's activity in private repositories. Repository names and contents were not disclosed. For public-only tokens the heatmap now only counts activity visible to anonymous users.

### References

- [GitHub Security Advisory GHSA-jr76-w9m3-3p68](https://github.com/go-gitea/gitea/security/advisories/GHSA-jr76-w9m3-3p68) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39690](https://github.com/go-gitea/gitea/pull/39690) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #39853](https://github.com/go-gitea/gitea/pull/39853) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-118394](https://tracker.security.nixos.org/suggestions/by-id/64776) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118394))

**Gitea OAuth2 userinfo private group disclosure to public-only tokens**
The OAuth2 userinfo endpoint (`/login/oauth/userinfo`) decided whether to limit the `groups` claim to public organizations by re-parsing the `Authorization` header as an OAuth2 access token instead of using the scope of the credential that authenticated the request. When a public-only OAuth2 token was sent as a query parameter or form field, or a public-only personal access token was used, that scope came back empty and the claim listed the token owner's private organizations, teams and concealed memberships. The disclosure is limited to the owner's organization and team names and memberships; no repository content is exposed. The endpoint now uses the scope of the authenticating token.

### References

- [GitHub Security Advisory GHSA-q9gm-9c7q-c5hq](https://github.com/go-gitea/gitea/security/advisories/GHSA-q9gm-9c7q-c5hq) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39690](https://github.com/go-gitea/gitea/pull/39690) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #39853](https://github.com/go-gitea/gitea/pull/39853) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-119625](https://tracker.security.nixos.org/suggestions/by-id/64777) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119625))

**Gitea user and organization feed token scope bypass**
The `/{username}` web route accepted personal access tokens over HTTP Basic authentication without checking their scope. A token confined to an unrelated scope, such as `read:issue`, could read its owner's private activity through the user RSS/Atom feed and the profile activity tab, and other members' activity in a private organization through the organization feed; a public-only token could list the owner's private repositories and organizations and render private profile READMEs. For a site administrator's token this applied to every account. Tokens are now accepted on this route only for feeds, which require `read:user` or `read:organization`.

### References

- [GitHub Security Advisory GHSA-3fv3-hhmm-4x2q](https://github.com/go-gitea/gitea/security/advisories/GHSA-3fv3-hhmm-4x2q) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39945](https://github.com/go-gitea/gitea/pull/39945) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #40115](https://github.com/go-gitea/gitea/pull/40115) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-118386](https://tracker.security.nixos.org/suggestions/by-id/64733) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118386))

**Gitea Actions fork workflow trust through pull request review commit**
Workflows triggered by a pull request review were read from the commit named in the review's `commit_id`, while the fork restrictions were decided by the reviewed pull request, and the commit was not checked to belong to that pull request. A user with read access to a repository could place a commit of their own in it, through a fork pull request or an AGit push, and submit a review naming that commit on a pull request whose head branch is in the same repository. On instances with a runner serving the repository, the attacker's workflow then ran without approval, received the Actions secrets of the repository and its owner, and got a `GITEA_TOKEN` with write access to the repository. Review-triggered workflows now run on the pull request head.

### References

- [GitHub Security Advisory GHSA-32h8-5xqg-h466](https://github.com/go-gitea/gitea/security/advisories/GHSA-32h8-5xqg-h466) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #40099](https://github.com/go-gitea/gitea/pull/40099) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #40117](https://github.com/go-gitea/gitea/pull/40117) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-116289](https://tracker.security.nixos.org/suggestions/by-id/64738) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116289))

**Gitea public-only token bypass through Actions runner registration**
Gitea did not reject personal access tokens restricted to public resources (`public-only`) on the organization Actions runner registration-token endpoint, and the runner registered with the resulting token was not limited to public repositories. Holding only such a token with `write:organization` that belongs to an owner of a public organization, an attacker could register an organization-level runner and receive jobs of the organization's private repositories that have Actions enabled, including the workflow content, Actions secrets and variables, and a task token with access to the private repository. The issue widens what the restricted token can reach; it gives nothing beyond what the owner's full account can already do.

### References

- [GitHub Security Advisory GHSA-qcgm-ggp8-22qc](https://github.com/go-gitea/gitea/security/advisories/GHSA-qcgm-ggp8-22qc) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39690](https://github.com/go-gitea/gitea/pull/39690) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #39853](https://github.com/go-gitea/gitea/pull/39853) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-117677](https://tracker.security.nixos.org/suggestions/by-id/64743) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-117677))

**Gitea Helm chart upload decompression denial of service**
When parsing an uploaded Helm chart, Gitea decompressed the archive and read every tar entry while looking for `Chart.yaml` without limiting the decompressed size, and did so before the package size quota was checked; the quota only considers the compressed upload size. A user with package write access to an owner, for example their own account on an instance with open registration, could repeatedly upload small, highly compressed archives that make the server spend CPU time proportional to the decompressed size, degrading the availability of the Gitea instance. The issue does not allow code execution or data access.

### References

- [GitHub Security Advisory GHSA-r6mh-qg79-rqj2](https://github.com/go-gitea/gitea/security/advisories/GHSA-r6mh-qg79-rqj2) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39942](https://github.com/go-gitea/gitea/pull/39942) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #40085](https://github.com/go-gitea/gitea/pull/40085) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-117646](https://tracker.security.nixos.org/suggestions/by-id/64744) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-117646))

**Gitea private repository listing to public-only tokens on profiles**
The repositories, stars and watching tabs of user profiles and the repository list of organization home pages included private repositories for every signed-in request without checking whether the request used a personal access token restricted to public resources (`public-only`). A holder of such a token could list the private repositories visible to the token's owner, and that user's stars and watches of private repositories. The API and the profile activity tab already applied the restriction. The impact is disclosure of repository names and metadata, not of repository content.

### References

- [GitHub Security Advisory GHSA-wxcq-p34j-7cjj](https://github.com/go-gitea/gitea/security/advisories/GHSA-wxcq-p34j-7cjj) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39690](https://github.com/go-gitea/gitea/pull/39690) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #39853](https://github.com/go-gitea/gitea/pull/39853) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-118504](https://tracker.security.nixos.org/suggestions/by-id/64748) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118504))

**Gitea issue changes on archived repositories through the API**
The web interface blocks issue and pull request changes on archived repositories, but several issue routes of the REST API did not check whether the repository is archived. A user allowed to change issues of an archived repository could use the API to edit, close or delete issues, change labels and deadlines, add or delete tracked time and stopwatches, add reactions, change issue blocks, and pin issues, altering data that archiving is meant to freeze. Gitea 28.2.0 added the check to the issue edit, delete and label routes; Gitea 28.3.0 applies it to all modifying repository API requests.

### References

- [GitHub Security Advisory GHSA-vmrc-8q2x-573x](https://github.com/go-gitea/gitea/security/advisories/GHSA-vmrc-8q2x-573x) (`vendor-advisory`)
- [Partial fix (issue edit, delete and labels): go-gitea/gitea pull request #39839](https://github.com/go-gitea/gitea/pull/39839) (`patch`)
- [Partial fix backport to release/v28: go-gitea/gitea pull request #39847](https://github.com/go-gitea/gitea/pull/39847) (`patch`)
- [Fix: go-gitea/gitea pull request #39942](https://github.com/go-gitea/gitea/pull/39942) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #40085](https://github.com/go-gitea/gitea/pull/40085) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-119441](https://tracker.security.nixos.org/suggestions/by-id/64752) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119441))

**Gitea public-only token bypass on bulk organization repository deletion**
`DELETE /api/v1/orgs/{org}/repos` deletes all repositories of an organization, but it did not enforce the public-only restriction of access tokens: the route only checked that the organization itself was public. A public-only token of an owner of a public organization could therefore permanently delete the organization's private repositories, which such a token must not reach. Routes that require organization ownership now reject public-only tokens.

### References

- [GitHub Security Advisory GHSA-jh8p-x4ch-389q](https://github.com/go-gitea/gitea/security/advisories/GHSA-jh8p-x4ch-389q) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39690](https://github.com/go-gitea/gitea/pull/39690) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #39853](https://github.com/go-gitea/gitea/pull/39853) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-117635](https://tracker.security.nixos.org/suggestions/by-id/64756) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-117635))

**Gitea admin API public-only token scope bypass**
The `/api/v1/admin` route group did not enforce the `public-only` restriction of personal access tokens. A public-only token with admin scope issued by a site administrator could therefore list private organizations and the email addresses of all users, create organizations, obtain runner registration tokens and create new site administrator accounts, the last of which persists after the token is revoked. Tokens of users who are not site administrators cannot reach these routes; public-only tokens are now rejected on the admin API.

### References

- [GitHub Security Advisory GHSA-37xv-m4w7-j2fh](https://github.com/go-gitea/gitea/security/advisories/GHSA-37xv-m4w7-j2fh) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39690](https://github.com/go-gitea/gitea/pull/39690) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #39853](https://github.com/go-gitea/gitea/pull/39853) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-113429](https://tracker.security.nixos.org/suggestions/by-id/64759) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113429))

**Gitea stored XSS through legacy Actions artifact Content-Encoding**
Legacy (v1 to v3) Actions artifact uploads stored the request's `Content-Encoding` header unchecked in the column that is served as the artifact's `Content-Type` on download, and a value starting with `video/` or `audio/` also removed the sandboxing Content-Security-Policy. A user who can run an Actions job could upload an artifact that a browser renders as HTML on the Gitea origin when the direct artifact download URL is opened, and the URL is reachable anonymously on public repositories. A victim who opens the link runs the attacker's script with their own session, which for an administrator means control of the instance. Legacy uploads now store only the `gzip` marker, and the special serve headers are chosen only for valid media types.

### References

- [GitHub Security Advisory GHSA-9v6p-xpcp-7488](https://github.com/go-gitea/gitea/security/advisories/GHSA-9v6p-xpcp-7488) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39855](https://github.com/go-gitea/gitea/pull/39855) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #39996](https://github.com/go-gitea/gitea/pull/39996) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-116474](https://tracker.security.nixos.org/suggestions/by-id/64764) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116474))

**Gitea Actions job token spoofing of instance-signed commits**
The `GITEA_TOKEN` of a Gitea Actions job authenticates as the `gitea-actions` system user, and the `/api/v1/user` email and GPG key endpoints accepted that user, so a job could register an email address and a GPG key on it; without required email confirmation (the default) the address is stored as activated. Commit verification treats a key without a real owner as the instance signing key, so any user who can run a workflow job could make commits signed with their own key show as trusted and signed by the instance in every repository where they appear, including pull requests to repositories the user cannot write to. The impact is limited to the displayed signature status: enforcement such as required signed commits only checks that a signature is verified and is unaffected, and no access is gained. The `/api/v1/user` routes now reject system users.

### References

- [GitHub Security Advisory GHSA-mf6p-vqpw-3r7x](https://github.com/go-gitea/gitea/security/advisories/GHSA-mf6p-vqpw-3r7x) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39945](https://github.com/go-gitea/gitea/pull/39945) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #40115](https://github.com/go-gitea/gitea/pull/40115) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-112887](https://tracker.security.nixos.org/suggestions/by-id/64783) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-112887))

**Gitea Actions task token private repository enumeration**
Gitea Actions task tokens authenticate to the REST API as a shared system user with a negative ID, which repository, organization, project and key filters treated as having no owner restriction, and the token carried no API scope to restrict user-scoped routes. A user who can run a workflow could use the job's token with `GET /api/v1/user/repos` to list every repository on the instance, including private repositories of other users and organizations, with their metadata. Repository contents remained protected by per-repository permission checks. System users now own nothing, and `/api/v1/user` routes other than `GET /api/v1/user` accept only individual and bot accounts.

### References

- [GitHub Security Advisory GHSA-8r36-6j2c-3gmv](https://github.com/go-gitea/gitea/security/advisories/GHSA-8r36-6j2c-3gmv) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39945](https://github.com/go-gitea/gitea/pull/39945) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #40115](https://github.com/go-gitea/gitea/pull/40115) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-119627](https://tracker.security.nixos.org/suggestions/by-id/64784) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119627))

**Gitea limited-visibility profile disclosure with public-only tokens**
The web profile and RSS/Atom feed routes of users and organizations checked only whether a signed-in viewer could see a limited-visibility owner, without considering the `public-only` restriction of the personal access token used to authenticate. Any user holding a public-only token could send it over HTTP Basic authentication to read the profile and activity feed of limited-visibility users and organizations, which are hidden from anonymous visitors and refused on the equivalent API routes. The disclosure covers existence, profile metadata and public activity; it does not grant write access.

### References

- [GitHub Security Advisory GHSA-5j4v-rwqr-vpq7](https://github.com/go-gitea/gitea/security/advisories/GHSA-5j4v-rwqr-vpq7) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39690](https://github.com/go-gitea/gitea/pull/39690) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #39853](https://github.com/go-gitea/gitea/pull/39853) (`patch`)
- [Fix: go-gitea/gitea pull request #39945](https://github.com/go-gitea/gitea/pull/39945) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #40115](https://github.com/go-gitea/gitea/pull/40115) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-117685](https://tracker.security.nixos.org/suggestions/by-id/64786) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-117685))

**Gitea public-only package token access to private OCI blobs**
The OCI registry's cross-repository blob mount checked the target package against the token's `public-only` restriction, but checked the source blob only against the full account permissions of the token owner. A `public-only` token with `write:package` scope, whose owner can read a private package and write to a public package namespace, could mount a blob of the private package into the public package. The private blob, such as a container layer, could then be downloaded by anyone through the public package.

### References

- [GitHub Security Advisory GHSA-8g99-g36h-5p2w](https://github.com/go-gitea/gitea/security/advisories/GHSA-8g99-g36h-5p2w) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39690](https://github.com/go-gitea/gitea/pull/39690) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #39853](https://github.com/go-gitea/gitea/pull/39853) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-116296](https://tracker.security.nixos.org/suggestions/by-id/64796) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116296))

**Gitea archived repository release, milestone and label modification**
The API routes for releases, release assets, milestones and repository labels did not reject changes to archived repositories. A user with write access to an archived repository, or a holder of such a user's write-scoped token, could replace or delete release assets while keeping their download URLs, delete releases and tags, and create, edit or delete milestones and labels of a repository that is meant to be read-only. Changing requests on these routes now return 423 Locked for archived repositories.

### References

- [GitHub Security Advisory GHSA-6h2f-c8jm-84hc](https://github.com/go-gitea/gitea/security/advisories/GHSA-6h2f-c8jm-84hc) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39942](https://github.com/go-gitea/gitea/pull/39942) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #40085](https://github.com/go-gitea/gitea/pull/40085) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-118395](https://tracker.security.nixos.org/suggestions/by-id/64758) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118395))

**Gitea public-only token bypass in repository and organization creation**
Gitea 1.27.3 stopped personal access tokens restricted to public resources (`public-only`) from creating repositories through `POST /api/v1/user/repos` and `POST /api/v1/repos/migrate`, but `POST /api/v1/org/{org}/repos`, `POST /api/v1/orgs/{org}/repos`, `POST /api/v1/orgs` and `POST /api/v1/repos/{owner}/{repo}/generate` still accepted such tokens. A holder of a public-only token with the needed write scopes could create private repositories in organizations where the token's owner may create repositories, create private organizations, and generate private repositories from templates. The token still could not read the private repositories it created.

### References

- [GitHub Security Advisory GHSA-x5v4-836g-f95x](https://github.com/go-gitea/gitea/security/advisories/GHSA-x5v4-836g-f95x) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39690](https://github.com/go-gitea/gitea/pull/39690) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #39853](https://github.com/go-gitea/gitea/pull/39853) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-118389](https://tracker.security.nixos.org/suggestions/by-id/72908) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118389))

**Gitea RubyGems compact index injection through package metadata**
The RubyGems package registry accepted gems whose platform, dependency names or dependency version requirements contain newline characters. Because the compact index served to clients is line-based, a user who can publish a gem to an owner's registry could forge index entries, such as packages that do not exist or additional versions of an existing gem with dependencies of their choice. Clients that resolve gems from that registry could then be led to install attacker-chosen dependencies. Gems with such metadata are now rejected.

### References

- [GitHub Security Advisory GHSA-49c9-hm8q-6rvq](https://github.com/go-gitea/gitea/security/advisories/GHSA-49c9-hm8q-6rvq) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39782](https://github.com/go-gitea/gitea/pull/39782) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #39900](https://github.com/go-gitea/gitea/pull/39900) (`patch`)
- [Gitea 28.4.0 release announcement](https://blog.gitea.com/release-of-28.4.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## [CVE-2026-117649](https://tracker.security.nixos.org/suggestions/by-id/64797) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-117649))

**Gitea private issue disclosure through issue dependency timeline events**
The issue timeline API and the web issue page hid cross-reference events that point at issues the reader cannot access, but not "dependency added" and "dependency removed" events. When a readable issue had been linked as a dependency to an issue in a repository the reader cannot access, for example a private repository, any reader of the first issue, including anonymous users of a public repository, received the linked issue's current title, body, state, labels, poster and attachment names through the API, and its repository, number and title on the web page. Creating the link requires access to both issues; comments and attachment downloads of the linked issue stayed protected. Dependency events are now filtered with the same read permission check; a related exposure of unlinked attachment metadata through hidden dependency placeholders was already fixed in 28.2.0.

### References

- [GitHub Security Advisory GHSA-p86q-78gw-8f3f](https://github.com/go-gitea/gitea/security/advisories/GHSA-p86q-78gw-8f3f) (`vendor-advisory`)
- [Fix: go-gitea/gitea pull request #39942](https://github.com/go-gitea/gitea/pull/39942) (`patch`)
- [Fix backport to release/v28: go-gitea/gitea pull request #40085](https://github.com/go-gitea/gitea/pull/40085) (`patch`)
- [Related fix (hidden dependency attachments, 28.2.0): go-gitea/gitea pull request #39839](https://github.com/go-gitea/gitea/pull/39839) (`patch`)
- [Related fix backport to release/v28 (28.2.0): go-gitea/gitea pull request #39847](https://github.com/go-gitea/gitea/pull/39847) (`patch`)
- [Gitea 28.3.0 release announcement](https://blog.gitea.com/release-of-28.3.0/) (`release-notes`)
- [go-gitea/gitea v28.3.0 release](https://github.com/go-gitea/gitea/releases/tag/v28.3.0) (`release-notes`)

## Affected packages

- `gitea` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitea+in%3Atitle))
  - 28.3.0@master
  - 1.27.3@release-26.05
- `terraform-providers.go-gitea_gitea` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+terraform-providers.go-gitea_gitea+in%3Atitle))
  - 0.8.1@master
  - 0.7.0@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591253
